#!/bin/bash
# GLORES Stanford tests (GST): regenerates the data set in ~/Datasets/gst_dataset
# (full rotation domain: rot360 1; see cfg/create_dataset_gst.txt). Stops at the first failure.
set -e
cd "$(dirname "$0")"
APP=build/create_dataset
CFGFILE=cfg/create_dataset_gst.txt
mkdir -p ~/Datasets/gst_dataset

${APP} -cfg ${CFGFILE}                       # noise 0, no occlusion (sample 200)
${APP} -cfg ${CFGFILE} -num 1000             # sample 1000
for s in 0.01 0.02 0.05 0.08 0.10; do ${APP} -cfg ${CFGFILE} -noiseSigma $s; done
for o in 0.01 0.03 0.05 0.08 0.10 0.15 0.20; do ${APP} -cfg ${CFGFILE} -occlPerc $o; done
# random (outlier) points, as a fraction of the points (now actually added: they were not before)
for r in 0.20 0.50 1.00; do ${APP} -cfg ${CFGFILE} -randPerc $r; done
echo "GST data set generated in ~/Datasets/gst_dataset"
