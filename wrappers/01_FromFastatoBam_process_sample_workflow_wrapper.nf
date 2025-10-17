nextflow.enable.dsl = 2
include { demultiplexing } from './process/01_FromFastatoBam_process_sample.nf'

workflow DEMUX {
  take:
	multiplexed_dir_ch
	barcodes_ch
	enzyme_ch
  main:
	demultiplexing(multiplexed_dir_ch, barcodes_ch, enzyme_ch)
  emit:
	demux_files = demultiplexing.out.demux_files
}
