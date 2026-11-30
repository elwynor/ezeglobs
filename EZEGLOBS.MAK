###############################################################################
#####               This makefile generates EZEGLOBS.DLL                   #####
###############################################################################
!include $(WGDEV)\src\gcrules.mak

VIRDIR = .\GCVIRDAT

DLLLIB =            \
     $(DLLLIB)      \
     wgserver.lib   \
     galme.lib      \
     galgsbl.lib

VIRFILES =          \
     GCVIRDAT\ezegchat.vir   \
     GCVIRDAT\ezegram.vir   \
     GCVIRDAT\ezegnot.vir   \
     GCVIRDAT\ezegsus.vir   \
     GCVIRDAT\ezeguser.vir
     
!if $(OS) == WG2
DLLLIB = $(DLLLIB) $(BORLAND)\lib\mathh.lib ${DOSEXT}\bc4\lib\phapi.lib
MATHDLL = $(DOSEXT)\bc4\lib\fpdmy
DEFILE = $(WGLIBDIR)\mathdef.def
!endif

OBJFILES =          \
     ${TEMPDIR}\mjrtime.obj    \
     ${TEMPDIR}\daterous.obj   \
     ${TEMPDIR}\globrous.obj   \
     ${TEMPDIR}\ezeglobs.obj     

ezeglobs.dll:       \
     $(GCBUILD)     \
     $(OBJFILES)    \
     $(DLLLIB)      \
     $(DEFILE)      \
     $(VIRFILES)
     $(LINK) $(LIBCMD) @&&|
$(PRODLL) ${MATHDLL} $(OBJFILES)
$(RUNDIR)\$&
$(RUNDIR)\$&
$(DLLLIB) $(LINKDLL)
$(DEFILE)
|
