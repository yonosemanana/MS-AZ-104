param virtualMachines_vm_test_name string = 'vm-test'
param disks_vm_test_OsDisk_1_db59a9fd75354536895f9f7dfc125426_externalid string = '/subscriptions/cc09db0e-edb8-473a-9351-222b0c509215/resourceGroups/ALPE-LAB-VM/providers/Microsoft.Compute/disks/vm-test_OsDisk_1_db59a9fd75354536895f9f7dfc125426'
param networkInterfaces_vm_test_externalid string = '/subscriptions/cc09db0e-edb8-473a-9351-222b0c509215/resourceGroups/alpe-lab-vm/providers/Microsoft.Network/networkInterfaces/vm-test'

resource virtualMachines_vm_test_name_resource 'Microsoft.Compute/virtualMachines@2025-04-01' = {
  name: virtualMachines_vm_test_name
  location: 'westeurope'
  properties: {
    hardwareProfile: {
      vmSize: 'Standard_D2s_v3'
    }
    storageProfile: {
      imageReference: {
        publisher: 'MicrosoftWindowsServer'
        offer: 'WindowsServer'
        sku: '2022-datacenter-azure-edition'
        version: 'latest'
      }
      osDisk: {
        osType: 'Windows'
        name: '${virtualMachines_vm_test_name}_OsDisk_1_db59a9fd75354536895f9f7dfc125426'
        createOption: 'FromImage'
        caching: 'ReadWrite'
        managedDisk: {
          id: disks_vm_test_OsDisk_1_db59a9fd75354536895f9f7dfc125426_externalid
        }
        deleteOption: 'Detach'
      }
      dataDisks: []
      diskControllerType: 'SCSI'
      alignRegionalDisksToVMZone: false
    }
    osProfile: {
      computerName: virtualMachines_vm_test_name
      adminUsername: 'alper'
      windowsConfiguration: {
        provisionVMAgent: true
        enableAutomaticUpdates: true
        patchSettings: {
          patchMode: 'AutomaticByOS'
          assessmentMode: 'ImageDefault'
        }
      }
      secrets: []
      allowExtensionOperations: true
      requireGuestProvisionSignal: true
    }
    securityProfile: {
      uefiSettings: {
        secureBootEnabled: true
        vTpmEnabled: true
      }
      securityType: 'TrustedLaunch'
    }
    networkProfile: {
      networkInterfaces: [
        {
          id: networkInterfaces_vm_test_externalid
        }
      ]
    }
  }
}
