# Roadmap

## V1: Core Only

- URDF disabled
- Coal/collision disabled
- Python disabled
- C++17 Android shared library
- Intended for manually constructed models and app-specific serialized models

## V2: URDF Parser

Enable `BUILD_WITH_URDF_SUPPORT=ON` after Android builds are available for:

- `urdfdom_headers`
- `urdfdom`
- `console_bridge`
- `tinyxml2`
- `Boost::filesystem`

Recommended app behavior:

- Expand xacro outside Android.
- Copy URDF and resources from assets into app-private storage.
- Implement `package://` path mapping before calling Pinocchio parser APIs.

## V3: Coal Collision

Enable `BUILD_WITH_COLLISION_SUPPORT=ON` after Android builds are available for `coal` and its dependency chain.

Recommended rollout:

- Validate primitive shapes first: box, sphere, cylinder, capsule.
- Add mesh loading later.
- Add collision pairs and minimum-distance constraints for IK/QP after primitive tests pass.
