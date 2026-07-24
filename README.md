CAD Electrical Layer Management

A collection of AutoLISP utilities for ZWCAD/AutoCAD that simplify the management of electrical drawing layers.

________
Features :

Show or hide predefined electrical discipline layers.
Manage viewport-specific layer visibility.
Speed up navigation between electrical systems during drafting.
Reduce repetitive manual layer operations.

________
Files :

LayOnOff.lsp – Controls global layer visibility.
VPLayOnOff.lsp – Controls viewport-specific layer visibility using VPLAYER.

________
Installation :
Download the .lsp files.
Load them using the APPLOAD command.
(Optional) Add them to the Startup Suite for automatic loading.

________
Usage :

After loading the LISP files, run the configured commands from the command line to show or hide the predefined electrical layer groups.

The scripts are intended for electrical projects following a consistent layer naming convention. Layer names can be modified in the source code to match your company's standards.

________
Compatibility :
ZWCAD
AutoCAD (commands used are standard AutoLISP/Visual LISP)

________
License :

This project is provided as-is and may be modified for personal or commercial use.
