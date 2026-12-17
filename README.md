# Pre requisites

1) Create an AWS identity for Terraform (preferably a role with short-lived credentials).
2) Grant it the required IAM permissions for the resources Terraform manages.
3) Check AWS Organizations service control policies (SCPs) that apply to the account. An SCP explicit deny overrides IAM allows, including administrator or `s3:CreateBucket` permissions. An Organizations administrator must update the applicable SCP or its conditions before Terraform can perform a denied operation; adding permissions to the IAM user will not resolve it.

If Terraform reports that an action is denied by an SCP, use the policy ID in the error to find the SCP and review its attachments and conditions at the root, OU, and account levels. Make only the narrow policy change needed, then retry Terraform.
4) Note if free account then probably will be allowed for your aws region only

| Resource | Access | 
| --- | --- | 
| s3 bucket | AmazonS3FullAccess |

# Local setup

In vs code install extension https://marketplace.visualstudio.com/items?itemName=HashiCorp.terraform

# Run locally

```bash
export AWS_ACCESS_KEY_ID=<ACCESS_KEY>
export AWS_SECRET_ACCESS_KEY=<SECRET_ACCESS_KEY>
```

OR 

```powershell
$env:AWS_ACCESS_KEY_ID = <ACCESS_KEY>
$env:AWS_SECRET_ACCESS_KEY = <SECRET_ACCESS_KEY>
```

## Terraform init (for setting up backend for state)

```powershell
terraform init
```
## Terraform validate

```powershell
terraform validate -var-file="enviornments\dev\terraform.tfvars"
```

## Terraform plan

``` powershell
terraform plan -var-file="enviornments\dev\terraform.tfvars" -out="verify_tf.plan"
```

## Terraform apply

```powershell
terraform apply "verify_tf.plan"
```