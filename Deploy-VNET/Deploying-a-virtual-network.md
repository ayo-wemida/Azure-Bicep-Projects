## Project Introduction

In this lab, I will deploy a virtual network in a resource group in an Azure subscription under my personal Azure tenant. You should already have experience deploying this in the portal to better understand the value of using IaC to complete this task.
The benefits include
+ Enhaces standardization in an org's deployment and eliminating confusion
+ Improves repeatability
+ Significantly reduces deployment time, especially when dealing with an organization with a large footprint
+ Improves security and auditing capabilities

## VNET details

First we will build a virtual network consisting of two subnets. The idea is to think of a company using microsoft Azure to host resources for their Non-Technical group in a separate subnet. This is done to add a layer of protection by segmenting the network in a way that isolates riskier employees. The non-technical groups are typically more likely to pose a security risk and we want to make sure the blast radius is minimized and isolated instead of using a generally flat network to host all resources. This approach should obviously be paired with other security measures and tools provided by Azure


```Architecture of the network
├── Management Group
|   ├── Azure Subscription
|   |   ├── Resource Group
|   |   |   ├── VNET
|   |   |   |   ├── HR Subnet
|   |   |   |   └── Accounting Subnet
```

## Architecture diagram

![Network Layout](../images/Azure-Company-VNET.drawio.png)


** Note as you build the vnet.bicep file, azure cli compiles the bicep file and creates a corresponding ARM template name.json file when you run the bicep build as shown below

![compiled bicep to ARM template](../images/vnet-json-create.png)

At this point, refer to the vnet.bicep code and the main.bicep code

To run connect to your az account, run the following

```powershell
Connect-AzAccount -Tenant "Tenantcode"
```
And then verify using 

```powershell
Get-AzContext
```
**In case you do not already have the Az module, run the following in powershell to get it

```powershell
Install-Module -Name Az -Scope CurrentUser -Repository PSGallery
```

## Deploy the VNET
To deploy the resources we created here, we run the following

```powershell
New-AzResourceGroupDeployment -ResourceGroupName First-RG-From-Powershell -TemplateFile .\Deploy-VNET\vnet.bicep 
```
And you should get a result similar to this

![VNET Deployed](../images/Successful%20vnet%20deployment.png)

At this point you can log into your Azure portal and verify that all resources were created successfully and in the correct resource group
