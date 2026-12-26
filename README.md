# Pre requisites

1) Create an AWS identity for Terraform (preferably a role with short-lived credentials).
2) Grant it the required IAM permissions for the resources Terraform manages.
3) Check AWS Organizations service control policies (SCPs) that apply to the account. An SCP explicit deny overrides IAM allows, including administrator or `s3:CreateBucket` permissions. An Organizations administrator must update the applicable SCP or its conditions before Terraform can perform a denied operation; adding permissions to the IAM user will not resolve it.

If Terraform reports that an action is denied by an SCP, use the policy ID in the error to find the SCP and review its attachments and conditions at the root, OU, and account levels. Make only the narrow policy change needed, then retry Terraform.
4) Note if free account then probably will be allowed for your aws region only

# Github action setup
1) we trying to have plan and apply as 2 steps and plan to be reviewed and then apply will manually do
2) for doing we have dev and dev-apply as 2 env and secrets added to both.
<img width="1499" height="807" alt="image" src="https://github.com/user-attachments/assets/f2d66cc2-f877-4d41-a3de-9247613275fd" />


| Resource | Access | 
| --- | --- | 
| s3 bucket | AmazonS3FullAccess |
| ecr | AmazonEC2ContainerRegistryFullAccess |
| vpc | AmazonVPCFullAccess |
| EKS | IAMFullAccess (though custome policy needed to have limited scope. There are many IAM errors and given access based on error message rather all permissions) |
| Databricks workspace role | Scoped IAM role and inline-policy management permissions |


Workspace provisioning also needs the AWS Terraform identity to manage the
Databricks cross-account IAM role and inline policy (for example, `iam:CreateRole`,
`iam:PutRolePolicy`, and the corresponding read/tag/update/delete actions scoped
to that role). The Databricks OAuth service principal separately needs
account-level permissions to register the workspace resources.

# Local setup

In vs code install extension https://marketplace.visualstudio.com/items?itemName=HashiCorp.terraform

## Terraform modules

The root configuration calls reusable modules for S3, ECR, VPC networking, and
Databricks workspace provisioning. The `modules/databricks_workspace` module
creates the AWS cross-account role and root storage bucket, registers the
credentials, storage, and VPC configurations with the Databricks account, and
creates the workspace. It consumes VPC outputs from `modules/vpc`.

Set deployment-specific values, including the workspace name and globally
unique root bucket name, through the root variables and environment tfvars.

# Run locally

## Note:  we not able to create workspace. Tried and checked manually as well. There is paid plan to be taken in AWS. they stopped databricks free trial
https://docs.databricks.com/aws/en/admin/workspace/create-uc-workspace

```bash
export AWS_ACCESS_KEY_ID="<ACCESS_KEY>"
export AWS_SECRET_ACCESS_KEY="<SECRET_ACCESS_KEY>"
export AWS_REGION="eu-north-1"
export TF_VAR_databricks_account_id="<your account id>"
export DATABRICKS_HOST="https://accounts.cloud.databricks.com"
export DATABRICKS_ACCOUNT_ID="$TF_VAR_databricks_account_id"
export DATABRICKS_CLIENT_ID="<Databricks account service-principal client ID>"
export DATABRICKS_CLIENT_SECRET="<Databricks account service-principal OAuth secret>"
```

OR 

```powershell
$env:AWS_ACCESS_KEY_ID = "<ACCESS_KEY>"
$env:AWS_SECRET_ACCESS_KEY = "<SECRET_ACCESS_KEY>"
$env:AWS_REGION = "eu-north-1"
$env:TF_VAR_databricks_account_id="your account id"
$env:DATABRICKS_HOST = "https://accounts.cloud.databricks.com"
$env:DATABRICKS_ACCOUNT_ID = $env:TF_VAR_databricks_account_id
$env:DATABRICKS_CLIENT_ID = "<Databricks account service-principal client ID>"
$env:DATABRICKS_CLIENT_SECRET = "<Databricks account service-principal OAuth secret>"
```

The Databricks service principal must have account-level permission to manage
network configurations. AWS credentials and Databricks OAuth credentials are
separate. Confirm the account and workspace plan supports customer-managed AWS
networking before applying this VPC configuration.

## One-time state bootstrap

The GitHub Actions workflow uses the managed bucket as its Terraform state
backend at `tfstate/terraform.tfstate`. The bucket must exist before Terraform
can initialize that backend. For the first deployment only, create the bucket
using local state, then migrate that state to S3:

```powershell
terraform init -backend=false
terraform plan -var-file="enviornments\dev\terraform.tfvars" -out="verify_tf.plan"
terraform apply "verify_tf.plan"
terraform init -migrate-state `
  -backend-config="enviornments\dev\backend.hcl"
```

Before bootstrapping, set the bucket name and region in
`enviornments\dev\backend.hcl` to match `enviornments\dev\terraform.tfvars`.
The first local apply creates that bucket; only then can Terraform migrate the
state into it. Keep the workflow dispatch bucket and region inputs aligned with
the backend file. The prefixes in `enviornments\dev\terraform.tfvars` are
folder-like S3 key prefixes in this same bucket: `tfstate/`, `delta-lake/`,
`raw/`, `gold/`, and `silver/`. Terraform writes the actual state object to
`tfstate/terraform.tfstate`. S3 versioning is enabled, and Terraform prevents
accidental deletion of the bucket while it holds state.

## GitHub Actions deployment

Add the `AWS_ACCESS_KEY_ID` and `AWS_SECRET_ACCESS_KEY` repository secrets, plus
`databricks_account_id`, `DATABRICKS_CLIENT_ID`, and
`DATABRICKS_CLIENT_SECRET` to each target environment (`dev`, `uat`, and `prod`)
and its matching `-apply` environment. Configure required reviewers on the
`-apply` environments under **Settings > Environments**. The workflow publishes
a readable plan summary and waits for environment approval before applying
that exact saved plan. Restrict repository and workflow-run access
appropriately because Terraform plans and state can contain sensitive values.

## Terraform validate

```powershell
terraform init -backend-config="enviornments\dev\backend.hcl"
terraform validate
```

## Terraform plan

``` powershell
terraform init -backend-config="enviornments\dev\backend.hcl"

terraform init -reconfigure -backend-config="enviornments\dev\backend.hcl" -upgrade

terraform plan -var-file="enviornments\dev\terraform.tfvars" -out="verify_tf.plan"

terraform show -no-color "verify_tf.plan"
```

## Terraform apply

```powershell
terraform apply "verify_tf.plan"
```

## Terraform destroy

Applying this configuration creates billable AWS resources, including a NAT
Gateway and interface VPC endpoints, plus a Databricks workspace. Review the
plan and AWS/Databricks pricing before applying.

Do not destroy only `module.vpc` while the Databricks workspace exists. Remove
the workspace and its Databricks account registrations first. The workspace
root bucket has `prevent_destroy` enabled; back up or intentionally delete its
contents and remove that lifecycle guard before destroying the bucket and the
rest of the deployment.

## unlock plan if stuck 

Run this in **PowerShell**:
```powershell
terraform force-unlock 2b6d2d68-5d4a-9db7-930c-b52ad6a8a9fd
```

S3 Bucket

<img width="1112" height="497" alt="image" src="https://github.com/user-attachments/assets/d1e12f86-8fdf-4ab8-99e6-a2a5f27b2e16" />


ECR

<img width="1495" height="295" alt="image" src="https://github.com/user-attachments/assets/166a4526-2a71-4d86-8850-341483fc28bc" />

VPC

<img width="1502" height="702" alt="image" src="https://github.com/user-attachments/assets/5fc88b2d-5893-4b97-bf02-3603d0c769ab" />

EKS

<img width="1845" height="331" alt="image" src="https://github.com/user-attachments/assets/7d8dd564-f265-424b-aa40-6e2e844ee2be" />


