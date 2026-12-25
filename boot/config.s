%ifndef _BOOT_CONFIG
%define _BOOT_CONFIG

; Don't touch these, unless you really know what your doing
%define DEF_INITSEG     0x9000
%define DEF_SYSSEG      0x1000
%define DEF_SETUPSEG    0x9020
%define DEF_SYSSIZE     0x7F00

; internal svga startup constants

; VGA 80x25 mode
%define NORMAL_VGA      0xFFFF

; VGA 80x50 mode
%define EXTENDED_VGA    0xFFFE

; Ask for it at bootup
%define ASK_VGA         0xFFFD

%endif
