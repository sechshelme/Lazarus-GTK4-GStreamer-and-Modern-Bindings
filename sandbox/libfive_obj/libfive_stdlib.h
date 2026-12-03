#pragma once
#include "libfive.h"


// We accept trees for every argument, even those that would normally be
// floats, so that we can pass in free variables to parameterize shapes.
struct tvec2 {
    libfive_tree x, y;
};
struct tvec3 {
    libfive_tree x, y, z;
};
typedef libfive_tree tfloat;
typedef struct tvec2 tvec2;
typedef struct tvec3 tvec3;

////////////////////////////////////////////////////////////////////////////////

libfive_tree _union(
    // Returns the union of two shapes
    libfive_tree a, libfive_tree b);
libfive_tree intersection(
    // Returns the intersection of two shapes
    libfive_tree a, libfive_tree b);
libfive_tree inverse(
    // Returns a shape that's the inverse of the input shape
    libfive_tree a);
libfive_tree difference(
    // Subtracts the second shape from the first
    libfive_tree a, libfive_tree b);
libfive_tree offset(
    // Expand or contract a given shape by an offset
    // Positive offsets expand the shape; negative offsets shrink it
    libfive_tree a, tfloat o);
libfive_tree clearance(
    // Expands shape b by the given offset then subtracts it from shape a
    libfive_tree a, libfive_tree b, tfloat offset);
libfive_tree shell(
    // Returns a shell of a shape with the given offset
    libfive_tree a, tfloat offset);
libfive_tree blend_expt(
    // Blends two shapes by the given amount using exponents
    libfive_tree a, libfive_tree b, tfloat m);
libfive_tree blend_expt_unit(
    // Blends two shapes by the given amount using exponents,
    // with the blend term adjusted to produce results approximately
    // resembling blend_rough for values between 0 and 1.
    libfive_tree a, libfive_tree b, tfloat m);
libfive_tree blend_rough(
    // Blends two shapes by the given amount, using a fast-but-rough
    // CSG approximation that may not preserve gradients
    libfive_tree a, libfive_tree b, tfloat m);

libfive_tree blend_difference(
    // Blends the subtraction of b, with optional offset o,
    // from a, with smoothness m
    libfive_tree a, libfive_tree b,
    tfloat m, tfloat o__0);
libfive_tree morph(
    // Morphs between two shapes.
    // m = 0 produces a, m = 1 produces b
    libfive_tree a, libfive_tree b, tfloat m);
libfive_tree loft(
    // Produces a blended loft between a (at zmin) and b (at zmax)
    // a and b should be 2D shapes (i.e. invariant along the z axis)
    libfive_tree a, libfive_tree b, tfloat zmin, tfloat zmax);
libfive_tree loft_between(
    // Produces a blended loft between a (at lower.z) and b (at upper.z),
    // with XY coordinates remapped to slide between lower.xy and upper.xy.
    // a and b should be 2D shapes (i.e. invariant along the z axis)
    libfive_tree a, libfive_tree b, tvec3 lower, tvec3 upper);

////////////////////////////////////////////////////////////////////////////////

libfive_tree circle(
    // A 2D circle with the given radius and optional center
    tfloat r, tvec2 center__0);
libfive_tree ring(
    // A 2D ring with the given outer/inner radii and optional center
    tfloat ro, tfloat ri, tvec2 center__0);
libfive_tree polygon(
    // A polygon with center-to-vertex distance r and n sides
    tfloat r, int n, tvec2 center__0);
libfive_tree rectangle(
    // A rectangle with the given bounding corners
    tvec2 a, tvec2 b);
libfive_tree rounded_rectangle(
    // A rectangle with rounded corners
    tvec2 a, tvec2 b, tfloat r);
libfive_tree rectangle_exact(
    // A rectangle from an exact distance field
    tvec2 a, tvec2 b);
libfive_tree rectangle_centered_exact(
    // An exact-field rectangle at the (optional) center
    tvec2 size, tvec2 center__0);
libfive_tree triangle(
    // A 2D triangle
    tvec2 a, tvec2 b, tvec2 c);

libfive_tree box_mitered(
    // A box with the given bounds, which will stay creased if offset
    tvec3 a, tvec3 b);

libfive_tree box_mitered_centered(
    // A box with the given size and (optional) center, with edges that
    // will stay sharp if offset.
    tvec3 size, tvec3 center__0);
libfive_tree box_exact_centered(
    // A box with the given size, centered around the given point,
    // with a Euclidean distance metric
    tvec3 size, tvec3 center__0);
libfive_tree box_exact(
    // A box with the given bounds with a Euclidean distance metric
    tvec3 a, tvec3 b);
libfive_tree rounded_box(
    // Rounded box with the given bounds and radius (as a 0-1 fraction)
    tvec3 a, tvec3 b, tfloat r);
libfive_tree sphere(
    // A sphere with the given radius and (optional) center
    tfloat radius, tvec3 center__0);
libfive_tree half_space(
    // A plane which divides the world into inside and outside, defined by its
    // normal and a single point on the plane
    tvec3 norm, tvec3 point__0);
libfive_tree cylinder_z(
    // A cylinder with the given radius and height, extruded from the
    // (optional) base position.
    tfloat r, tfloat h, tvec3 base__0);
libfive_tree cone_ang_z(
    // A cone defined by its slope angle, height, and (optional) base location
    tfloat angle, tfloat height, tvec3 base__0);
libfive_tree cone_z(
    // A cone defined by its radius, height, and (optional) base location
    tfloat radius, tfloat height, tvec3 base__0);
libfive_tree pyramid_z(
    // A pyramid defined by its base rectangle, lower Z value, and height
    tvec2 a, tvec2 b, tfloat zmin, tfloat height);
libfive_tree torus_z(
    // A torus with the given outer radius, inner radius, and (optional) center
    tfloat ro, tfloat ri, tvec3 center__0);
libfive_tree gyroid(
    // A volume-filling gyroid with the given periods and thickness
    tvec3 period, tfloat thickness);
libfive_tree emptiness(
    // A value which is empty everywhere
    );

libfive_tree array_x(
    // Iterates a part in a 1D array
    libfive_tree shape, int nx, tfloat dx);
libfive_tree array_xy(
    // Iterates a part in a 2D array
    libfive_tree shape, int nx, int ny, tvec2 delta);
libfive_tree array_xyz(
    // Iterates a part in a 3D array
    libfive_tree shape, int nx, int ny, int nz, tvec3 delta);
libfive_tree array_polar_z(
    // Iterates a shape about an optional center position
    libfive_tree shape, int n, tvec2 center__0);
libfive_tree extrude_z(
    // Extrudes a 2D shape between zmin and zmax
    libfive_tree t, tfloat zmin, tfloat zmax);

////////////////////////////////////////////////////////////////////////////////

libfive_tree move(
    // Moves the given shape in 2D or 3D space
    libfive_tree t, tvec3 offset);
libfive_tree reflect_x(
    // Reflects a shape about the x origin or an optional offset
    libfive_tree t, tfloat x0__0);
libfive_tree reflect_y(
    // Reflects a shape about the y origin or an optional offset
    libfive_tree t, tfloat y0__0);
libfive_tree reflect_z(
    // Reflects a shape about the z origin or an optional offset
    libfive_tree t, tfloat z0__0);
libfive_tree reflect_xy(
    // Reflects a shape about the plane X=Y
    libfive_tree t);
libfive_tree reflect_yz(
    // Reflects a shape about the plane Y=Z
    libfive_tree t);
libfive_tree reflect_xz(
    // Reflects a shape about the plane X=Z
    libfive_tree t);
libfive_tree symmetric_x(
    // Clips the given shape at the x origin, then duplicates the remaining
    // shape reflected on the other side of the origin
    libfive_tree t);
libfive_tree symmetric_y(
    // Clips the given shape at the y origin, then duplicates the remaining
    // shape reflected on the other side of the origin
    libfive_tree t);
libfive_tree symmetric_z(
    // Clips the given shape at the z origin, then duplicates the remaining
    // shape reflected on the other side of the origin
    libfive_tree t);
libfive_tree scale_x(
    // Scales a shape by sx on the x axis about 0 or an optional offset
    libfive_tree t, tfloat sx, tfloat x0__0);
libfive_tree scale_y(
    // Scales a shape by sx on the x axis about 0 or an optional offset
    libfive_tree t, tfloat sy, tfloat y0__0);
libfive_tree scale_z(
    // Scales a shape by sx on the x axis about 0 or an optional offset
    libfive_tree t, tfloat sz, tfloat z0__0);
libfive_tree scale_xyz(
    // Scales a shape on all three axes, about 0 or an optional offset
    libfive_tree t, tvec3 s, tvec3 center__0);
libfive_tree rotate_x(
    // Rotate the given shape by an angle in radians
    // The center of rotation is [0 0 0] or specified by the optional argument
    libfive_tree t, tfloat angle, tvec3 center__0);
libfive_tree rotate_y(
    // Rotate the given shape by an angle in radians
    // The center of rotation is [0 0 0] or specified by the optional argument
    libfive_tree t, tfloat angle, tvec3 center__0);
libfive_tree rotate_z(
    // Rotate the given shape by an angle in radians
    // The center of rotation is [0 0 0] or specified by the optional argument
    libfive_tree t, tfloat angle, tvec3 center__0);
libfive_tree taper_x_y(
    // Tapers a shape along the x axis as a function of y
    // width = base-scale at base
    // width = scale at base + [0 h]
    libfive_tree shape, tvec2 base, tfloat h,
    tfloat scale, tfloat base_scale__1);
libfive_tree taper_xy_z(
    // Tapers a shape in the xy plane as a function of z
    // width = base-scale at base
    // width = scale at base + [0 0 height]
    libfive_tree shape, tvec3 base, tfloat height,
    tfloat scale, tfloat base_scale__1);
libfive_tree shear_x_y(
    // Shears a shape on the x axis as a function of y
    // offset = base-offset at base.y
    // offset = offset = base.y + h
    libfive_tree t, tvec2 base, tfloat height, tfloat offset,
    tfloat base_offset__0);
libfive_tree repel(
    // Repels the shape away from a point based upon a radius r,
    // with optional exaggeration
    libfive_tree shape, tvec3 locus,
    tfloat radius, tfloat exaggerate__1);
libfive_tree repel_x(
    // Repels the shape away from a YZ plane based upon a radius r,
    // with optional exaggeration
    libfive_tree shape, tvec3 locus,
    tfloat radius, tfloat exaggerate__1);
libfive_tree repel_y(
    // Repels the shape away from a XZ plane based upon a radius r,
    // with optional exaggeration
    libfive_tree shape, tvec3 locus,
    tfloat radius, tfloat exaggerate__1);
libfive_tree repel_z(
    // Repels the shape away from a XY plane based upon a radius r,
    // with optional exaggeration
    libfive_tree shape, tvec3 locus,
    tfloat radius, tfloat exaggerate__1);
libfive_tree repel_xy(
    // Repels the shape away from line parallel to the Z axis,
    // with a particular radius and optional exaggeration
    libfive_tree shape, tvec3 locus,
    tfloat radius, tfloat exaggerate__1);
libfive_tree repel_yz(
    // Repels the shape away from line parallel to the X axis,
    // with a particular radius and optional exaggeration
    libfive_tree shape, tvec3 locus,
    tfloat radius, tfloat exaggerate__1);
libfive_tree repel_xz(
    // Repels the shape away from line parallel to the Y axis,
    // with a particular radius and optional exaggeration
    libfive_tree shape, tvec3 locus,
    tfloat radius, tfloat exaggerate__1);
libfive_tree attract(
    // Attracts the shape away from a point based upon a radius r,
    // with optional exaggeration
    libfive_tree shape, tvec3 locus,
    tfloat radius, tfloat exaggerate__1);
libfive_tree attract_x(
    // Attracts the shape away from a YZ plane based upon a radius r,
    // with optional exaggeration
    libfive_tree shape, tvec3 locus,
    tfloat radius, tfloat exaggerate__1);
libfive_tree attract_y(
    // Attracts the shape away from a XZ plane based upon a radius r,
    // with optional exaggeration
    libfive_tree shape, tvec3 locus,
    tfloat radius, tfloat exaggerate__1);
libfive_tree attract_z(
    // Attracts the shape away from a XY plane based upon a radius r,
    // with optional exaggeration
    libfive_tree shape, tvec3 locus,
    tfloat radius, tfloat exaggerate__1);
libfive_tree attract_xy(
    // Attracts the shape away from line parallel to the Z axis,
    // with a particular radius and optional exaggeration
    libfive_tree shape, tvec3 locus,
    tfloat radius, tfloat exaggerate__1);
libfive_tree attract_yz(
    // Attracts the shape away from line parallel to the X axis,
    // with a particular radius and optional exaggeration
    libfive_tree shape, tvec3 locus,
    tfloat radius, tfloat exaggerate__1);
libfive_tree attract_xz(
    // Attracts the shape away from line parallel to the Y axis,
    // with a particular radius and optional exaggeration
    libfive_tree shape, tvec3 locus,
    tfloat radius, tfloat exaggerate__1);
libfive_tree revolve_y(
    // Revolves a 2D (XY) shape about a line parallel to the Y axis with the
    // given x value
    libfive_tree shape, tfloat x0__0);
libfive_tree twirl_x(
    // Twirls the shape in the x axis about the (optional) center point
    libfive_tree shape, tfloat amount, tfloat radius,
    tvec3 center__0);
libfive_tree twirl_axis_x(
    // Twirls the shape in the x axis about the line extending from the
    // (optional) center point
    libfive_tree shape, tfloat amount, tfloat radius,
    tvec3 center__0);
libfive_tree twirl_y(
    // Twirls the shape in the y axis about the (optional) center point
    libfive_tree shape, tfloat amount, tfloat radius,
    tvec3 center__0);
libfive_tree twirl_axis_y(
    // Twirls the shape in the y axis about the line extending from the
    // (optional) center point
    libfive_tree shape, tfloat amount, tfloat radius,
    tvec3 center__0);
libfive_tree twirl_z(
    // Twirls the shape in the z axis about the (optional) center point
    libfive_tree shape, tfloat amount, tfloat radius,
    tvec3 center__0);
libfive_tree twirl_axis_z(
    // Twirls the shape in the z axis about the line extending from the
    // (optional) center point
    libfive_tree shape, tfloat amount, tfloat radius,
    tvec3 center__0);

////////////////////////////////////////////////////////////////////////////////

libfive_tree text(
    // Returns the given text, rendered in a custom f-rep font
    // (with a character height of 1)
    const char* txt, tvec2 pos__0);

#ifdef __cplusplus
}
#endif
