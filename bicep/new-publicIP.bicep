@description('Name of public IP address')
param publicIPName string = 'newPublicIP'

resource myNewPublicIP 'Microsoft.Network/publicIPAddresses@2025-05-01'= {
    name: publicIPName
    sku: {
        name: 'Standard'}
    properties: {
        publicIPAllocationMethod: 'Static'}
    location: resourceGroup().location
    }