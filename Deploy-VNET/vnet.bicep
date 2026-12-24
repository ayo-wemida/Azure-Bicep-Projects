@description('VNET for Non Technical business unit')
param virtualNetworkName string = 'Non-Tech-VNET'

@description('Azure region for the virtual network.')
param location string = resourceGroup().location

@description('Address prefix for the virtual network.')
param addressPrefix string = '10.1.0.0/16'

@description('Name of the First subnet.')
param subnetNameA string = 'HR-subnet'

@description('Address prefix for the First subnet.')
param subnetAPrefix string = '10.1.1.0/24'

@description('Name of the Next Subnet')
param subnetNameB string = 'Account-subnet'

@description('Address prefix for the Second subnet.')
param subnetBPrefix string = '10.1.2.0/24'

resource virtualNetwork 'Microsoft.Network/virtualNetworks@2026-05-01' = {
  name: virtualNetworkName
  location: location
  properties: {
    addressSpace: {
      addressPrefixes: [
        addressPrefix
      ]
    }
    subnets: [
      {
        name: subnetNameA
        properties: {
          addressPrefix: subnetAPrefix
        }
      }
      {
        name: subnetNameB
        properties: {
          addressPrefix: subnetBPrefix
        }
      }
    ]
  }
}

output virtualNetworkId string = virtualNetwork.id
output subnetId string = virtualNetwork.properties.subnets[0].id
