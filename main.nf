nextflow.enable.dsl = 2

// the first subworkflow is the demultiplexing of the samples

include { DEMUX } from './wrappers/01_FromFastatoBam_process_sample_workflow_wrapper.nf'

workflow {
	//import the demultiplexing folder from the yaml file
	multiplexed_dir_ch = Channel.value( file(params.multiplexed_fastq) )
	barcodes_ch        = Channel.fromPath(params.barcodes, checkIfExists: true)
	enzyme_ch          = Channel.value(params.enzyme)
	
	demultiplexing(multiplexed_dir_ch, barcodes_ch, enzyme_ch)
