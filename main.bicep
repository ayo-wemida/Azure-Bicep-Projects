targetScope = 'resourceGroup'

module virtualNetwork './Deploy-VNET/vnet.bicep' = {
  name: 'deploy-vnet'
}

output virtualNetworkId string = virtualNetwork.outputs.virtualNetworkId
output hrSubnetId string = virtualNetwork.outputs.subnetId
