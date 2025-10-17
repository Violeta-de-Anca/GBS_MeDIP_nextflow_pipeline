// Enable DSL2 functionality
nextflow.enable.dsl = 2

// Process definition
process demultiplexing {
    publishDir "${params.outdir}/demultiplex", mode: "copy", overwrite: true

    input:
    path multiplexed_fastq, type: 'dir'
    path barcodes
    val  enzyme
// radtags needs a folder, not the name of the fastq files
    output:
    path "demux/*", emit: demux_files

    script:
    """
	mkdir -p demux
	process_radtags --threads ${task.cpus} -P -p $multiplexed_fastq -o demux -b $barcodes -e $enzyme -r -q -c --len-limit 20
    """
}
