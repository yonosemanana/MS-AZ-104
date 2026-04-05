
@description('')
@allowed(['true', 'false'])
param myFlag string

output message string = 'Hello, world! myFlag = ${myFlag}'