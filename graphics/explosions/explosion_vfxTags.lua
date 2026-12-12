--		EXAMPLE. MAKE BULLET EXPLOSION WITH LIGHTNING EFFECT:
--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------

-- Citizen.CreateThread(function()
--     while true do
--         Citizen.Wait(0)
--         if Citizen.InvokeNative(0x91AEF906BCA88877,0, 0x17BEC168) then   -- pressed E
-- 			local explosionTag_id = 12  -- EXP_TAG_BULLET, check all tags here: https://github.com/femga/rdr3_discoveries/blob/master/graphics/explosions/README.md
--         	local explosion_vfxTag_hash = 0x7DD07579 	-- applies effect exp_lightning_strike
--         	local ped = PlayerPedId()
--         	local ped_coords = GetEntityCoords(ped)
-- 			local x,y,z = table.unpack(ped_coords)
-- 			local forward_fix = 15
-- 			local forwardX=GetEntityForwardX(ped)
--     	    local forwardY=GetEntityForwardY(ped)
-- 	        local explosion_coords_x = x+(forwardX*forward_fix)
-- 	        local explosion_coords_y = y+(forwardY*forward_fix)
-- 	        local explosion_coords_z = z
-- 	        local damageScale = 1.0
-- 	        local isAudible = true
-- 	        local isInvisible = false
-- 	        local cameraShake = true
-- 	        -- ADD_EXPLOSION_WITH_USER_VFX:
-- 			Citizen.InvokeNative(0x53BA259F3A67A99E, explosion_coords_x, explosion_coords_y, explosion_coords_z, explosionTag_id, explosion_vfxTag_hash, damageScale, isAudible, isInvisible, cameraShake)
-- 		end
-- 	end
-- end)

------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------

-- explosion_vfxTags = {
-- 	explosion_vfxTag_hash, -- what effects are applied 
-- }




local explosion_vfxTags = {

	0x01A00532, -- EXP_VFXTAG_DIR_WATER_SPOUT (exp_water_spout)
	0x0B096860, -- EXP_VFXTAG_DIR_STEAM (exp_sht_steam)
	0x146DC46B, -- EXP_VFXTAG_DYNAMITE_OUTLAW (scr_exp_outlaw2_fortwall_mp, exp_grd_smoke_post)
	0x1FDD8CC7, -- EXP_VFXTAG_VEHICLE (exp_grd_dynamite, exp_grd_smoke_post)
	0x2FDA2B4A, -- EXP_VFXTAG_DYNAMITE (exp_grd_dynamite, exp_grd_smoke_post, exp_air_dynamite)
	0x316B7BA9, -- EXP_VFXTAG_TRACKING_ARROW (exp_tracking_arrow)
	0x3795856F, -- EXP_VFXTAG_FIRE_ARROW
	0x3EDF47EC, -- EXP_VFXTAG_DYNAMITE_REVENGE (scr_exp_revenge1_barricade_mp)
	0x4A602D1B, -- EXP_VFXTAG_BULLET (exp_bullet)
	0x59B3C676, -- EXP_VFXTAG_PHOSPHOROUS_BULLET (exp_incendiary_bullet)
	0x5D3481D8, -- EXP_VFXTAG_DYNAMITE_STACK (exp_dynamite_crates, exp_grd_smoke_post)
	0x61BEF304, -- EXP_VFXTAG_DIR_FLAME (exp_sht_flame)
	0x702BD2BF, -- EXP_VFXTAG_RIVER_BLAST (scr_utopia2_exp_ground)
	0x741CEF07, -- EXP_VFXTAG_DYNAMITE_VOLATILE (exp_grd_dynamite_volatile, exp_grd_smoke_post_volatile, exp_air_dynamite_volatile)
	0x7ADE335A, -- EXP_VFXTAG_POISON_BOTTLE (exp_poison_bottle)
	0x7DD07579, -- EXP_VFXTAG_LIGHTNING (exp_lightning_strike)
	0x7DF5D791, -- EXP_VFXTAG_TRAIN (exp_grd_dynamite, exp_grd_smoke_post)
	0x8DD5A8E5, -- EXP_VFXTAG_LANTERN (exp_grd_lantern)
	0x93FCC9C7, -- EXP_VFXTAG_CANNONBALL (exp_grd_cannon, exp_grd_smoke_post)
	0x9AE5CE85, -- EXP_VFXTAG_BOAT (exp_grd_dynamite, exp_air_dynamite)
	0xA0BF61B1, -- EXP_VFXTAG_FIRE_BOTTLE_VOLATILE (exp_air_firebottle_volatile)
	0xC22E127D, -- EXP_VFXTAG_DISC_POWDERKEG (scr_disc_cave_explosion)
	0xD06E43B6, -- EXP_VFXTAG_PLACED_DYNAMITE (exp_grd_dynamite_placed, exp_grd_smoke_post_small)
	0xE03C5FDF, -- EXP_VFXTAG_MOONSHINE (exp_grd_moonshine)
	0xE958B916, -- EXP_VFXTAG_FIRE_BOTTLE (exp_air_firebottle)
	0xF01E6471, -- EXP_VFXTAG_POISONED_WELL (scr_poisoned_well_exp)
	0xF36AD9AC, -- EXP_VFXTAG_TRN4_DYNAMITE (scr_trn4_wall_dynamite)
}
