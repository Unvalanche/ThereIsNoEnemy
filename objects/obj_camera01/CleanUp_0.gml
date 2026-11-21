// View 1 settings outlive this instance, so detach them before freeing what they point at.
view_set_visible(1, false);
view_set_surface_id(1, -1);
if (overlay_camera != -1) camera_destroy(overlay_camera);
if (surface_exists(overlay_surface)) surface_free(overlay_surface);
