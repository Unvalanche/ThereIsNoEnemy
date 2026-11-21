// A linked pair must name each other in `linked`; a one-way link moves nothing and is reported once here.
if (linked != noone && (!instance_exists(linked) || linked.linked != id))
{
    show_error(object_get_name(object_index) + " at (" + string(x) + ", " + string(y) + ") links to "
        + (instance_exists(linked) ? object_get_name(linked.object_index) + " at (" + string(linked.x) + ", " + string(linked.y) + ")" : "an instance that does not exist")
        + ", but that one does not link back to it.", false);
}
