Useful powershell commands. Temporary doc for now. 

Get-physicaldisk = will display all physical disks on the system. Useful for when you need to identify the type of drive installed without opening up the case.

Get-disk = Shows Windows disks, whether they are online, their size, partition style, etc.

Get-volume = Shows drive letters, file systems, available space, and volume health.

Get-Partition = Shows how each disk is partitioned.



Chkdsk /r = checks the disk for errors and attempts to repair them

sfc /scannow = scans protected windows system files and attempts to repair corrupted or missing files.