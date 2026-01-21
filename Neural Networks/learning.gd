extends Node



# entire dataset passed once through network forward and backward
var epoch

# piece of dataset fed to the network
var batch
var batch_size

# number of batches need to complete epoch
var iterations_number
var iteration
