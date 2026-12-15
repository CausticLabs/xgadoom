TARGET := ./bin/xgadoom.exe

WCCFLAGS := -d3 -omaxet -zp1 -4r -ei -j -zq -i=dmx -bt=dos 
#WCCFLAGS := -d3 -omaxet -zp1 -4r -ei -j -zq -i=dmx -bt=dos -dDEBUG -hw
WASMFLAGS := -d3 -bt=dos -zcm=tasm 
WLINKFLAGS := debug all SYSTEM dos4g option stack=65536 option map

86BOX := emu/86Box-Linux-x86_64-b6000.AppImage
TESTDIR := /mnt/dos #doom/

ASMSRC := $(shell find ./src/ -name '*.asm')
CSRC := $(shell find ./src/ -name '*.c')
LIBS := $(shell find ./lib/ -name '*.lib')

#The objects have to be linked in a certain order
OBJS := \
 i_main.obj \
 i_ibm.obj \
 i_sound.obj \
 i_cyber.obj \
 i_ibm_a.obj \
 planar.obj \
 tables.obj \
 f_finale.obj \
 d_main.obj \
 d_net.obj \
 g_game.obj \
 m_menu.obj \
 m_misc.obj \
 am_map.obj \
 p_ceilng.obj \
 p_doors.obj \
 p_enemy.obj \
 p_floor.obj \
 p_inter.obj \
 p_lights.obj \
 p_map.obj \
 p_maputl.obj \
 p_plats.obj \
 p_pspr.obj \
 p_setup.obj \
 p_sight.obj \
 p_spec.obj \
 p_switch.obj \
 p_mobj.obj \
 p_telept.obj \
 p_saveg.obj \
 p_tick.obj \
 p_user.obj \
 r_bsp.obj \
 r_data.obj \
 r_draw.obj \
 r_main.obj \
 r_sky.obj \
 r_plane.obj \
 r_segs.obj \
 r_things.obj \
 w_wad.obj \
 v_video.obj \
 z_zone.obj \
 st_stuff.obj \
 st_lib.obj \
 hu_stuff.obj \
 hu_lib.obj \
 wi_stuff.obj \
 s_sound.obj \
 sounds.obj \
 dutils.obj \
 f_wipe.obj \
 info.obj \
 pcfx.obj \
 dmx.obj \
 usrhooks.obj \
 mus2mid.obj

#Link the object, library files
$(TARGET): $(ASMSRC) $(CSRC)
	wlink $(WLINKFLAGS) $(patsubst %,FILE obj/%,$(OBJS)) $(patsubst %,LIBRARY %,$(LIBS)) NAME $(TARGET)
	rm -f ./*.err

#Compile the C code
$(CSRC):
	wcc386 $(WCCFLAGS) -fo=$(patsubst src/%.c,obj/%.obj, $@) $@

#Assemble the ASM code
$(ASMSRC):
	wasm $(WASMFLAGS) -fo=$(patsubst src/%.asm,obj/%.obj, $@) $@

clean:
	rm ./*.err
	rm bin/*.exe
	rm obj/*.obj 

#Run in an emulator
run:
	cp $(TARGET) $(TESTDIR)
	$(86BOX) -N --vmpath "emu/vm/IBM PS_2 Model 70 486 (Clone)"