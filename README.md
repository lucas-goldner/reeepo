# reeepo

Sample flutter app for fetching repository data from Github.

## Getting Started

For dev environment

```bash
$ flutter run --flavor dev
```

For prod environment

```bash
$ flutter run --flavor prod
```

## Future Enhancements

### Android Monochrome Icon Support for Material UI

Currently, the app uses adaptive icons with background and foreground layers. In the future, we can support monochrome icons for Material UI on Android by:

1. Creating monochrome icon assets (PNG format) for each density bucket (mdpi, hdpi, xhdpi, xxhdpi, xxxhdpi)
2. Placing them in the flavor-specific `mipmap-*` directories
3. Enabling the `<monochrome>` element in `android/app/src/*/res/mipmap-anydpi-v26/ic_launcher.xml`

This will allow the system to use the monochrome icon in Material You-compatible applications and when the user enables grayscale display options.
