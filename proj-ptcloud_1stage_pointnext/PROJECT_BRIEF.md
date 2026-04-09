# Goal

Tune PointNeXt to reach 80% mIoU on my RibSegv2 dataset.

# Task and Data

This dataset is originally a CT scan dataset released with the RibSeg v2 paper ([arXiv](https://arxiv.org/pdf/2210.09309), [github](https://github.com/HINTLab/RibSeg/), code in its `ribsgv2` branch).
The task is pointcloud-based semantic segmentation of rib cages,
where each rib is annotated as an individual class,
and other voxels being background.
The class set is {0: background, 1: rib1, 2: rib2, ..., 24: rib24}.
Those CT scans are originally 3D arraies,
converted to pointcloud volumes by thresholding their HU intensity with `HU > 200` as the HU of bones typically larger than 300.
The chosen voxels form a pointcloud volume.

# Codebase

The path to PointNeXt code base is at `$HOME$/codes/PointNeXt` on this machine,
where I already built some basic set-ups:
```
$HOME$/codes/PointNeXt/
|- run_ribseg.sh    # bash script to run training & testing
|- cfgs/ribsegv2/   # configuration files for PointNeXt on Ribsegv2
|- openpoints/dataset/ribsegv2/     # dataset class implementation for Ribsegv2
|- examples/segmentation/main.py    # adapted training & testing pipeline
`- log/ribsegv2/    # experiment folders of some tried I ran before, where mIoU are weirdly low
```
The conda virtual environment `cu116_pt1131` is installed for it.

# What to Try

- first check whether the current configurations in
`cfg/ribsegv2/default.yaml` and `cfg/ribsegv2/semseg-pointnext_xl.yaml`,
including model size, hyper-parameters, optimisations, data augmentation,
are reasonable as a starting version.
Update any you think is unsuitable.

-

# Constraints

# Current Status
