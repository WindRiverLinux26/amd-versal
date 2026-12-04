#
# Copyright (C) 2026 Wind River Systems, Inc.
#
COMPATIBLE_MACHINE:amd-versal2 = "amd-versal2"
TARGET_SUPPORTED_KTYPES:amd-versal2 = "standard preempt-rt"
# The kernel-cache BSP description is bsp/amd-versal-gen2 (branch yocto-6.18),
# not bsp/amd-versal2.
KMACHINE:amd-versal2 = "amd-versal-gen2"
KERNEL_VERSION_SANITY_SKIP:amd-versal2 = "1"
# SRCREV_machine, SRCREV_meta and LINUX_VERSION come from wrlinux srcrev.inc
# (kb-<KBRANCH> overrides).
