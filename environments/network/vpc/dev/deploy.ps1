param(
    [Parameter(Position = 0)]
    [ValidateSet("apply", "destroy")]
    [string]$Action
)

$ErrorActionPreference = "Stop"

#################################################
# CHECK TERRAFORM
#################################################

if (-not (Get-Command terraform -ErrorAction SilentlyContinue)) {
    Write-Error "Terraform is not installed or not available in PATH."
    exit 1
}

#################################################
# APPLY
#################################################

function Invoke-Apply {

    Write-Host "=================================="
    Write-Host "Terraform Init"
    Write-Host "=================================="

    terraform init
    if ($LASTEXITCODE -ne 0) { throw "Terraform init failed." }

    Write-Host "=================================="
    Write-Host "Terraform Validate"
    Write-Host "=================================="

    terraform validate
    if ($LASTEXITCODE -ne 0) { throw "Terraform validate failed." }

    Write-Host "=================================="
    Write-Host "Terraform Plan"
    Write-Host "=================================="

    terraform plan -var-file="terraform.tfvars"
    if ($LASTEXITCODE -ne 0) { throw "Terraform plan failed." }

    Write-Host "=================================="
    Write-Host "Terraform Apply"
    Write-Host "=================================="

    terraform apply -var-file="terraform.tfvars" --auto-approve
    if ($LASTEXITCODE -ne 0) { throw "Terraform apply failed." }
}

#################################################
# DESTROY
#################################################

function Invoke-Destroy {

    Write-Host "=================================="
    Write-Host "Terraform Destroy"
    Write-Host "=================================="

    terraform destroy -var-file="terraform.tfvars" --auto-approve
    if ($LASTEXITCODE -ne 0) { throw "Terraform destroy failed." }
}

#################################################
# MAIN
#################################################

try {

    switch ($Action) {

        "apply" {
            Invoke-Apply
        }

        "destroy" {
            Invoke-Destroy
        }

        default {
            Write-Host ""
            Write-Host "Usage:"
            Write-Host ".\deploy.ps1 apply"
            Write-Host ".\deploy.ps1 destroy"
            Write-Host ""
            exit 1
        }
    }

}
catch {
    Write-Host "ERROR: $_" -ForegroundColor Red
    exit 1
}
