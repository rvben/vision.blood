# vision

Process images, detect motion and track objects in pure Blood.

## Install

```sh
blood pkg add github:rvben/vision.blood@v0.1.0 --name vision
```

This workspace uses Blood 0.0.23.

## Usage

Feed a sequence of detections into `track` to associate objects across frames.
Use `Tracker.tracks` to inspect live tracks, including tentative tracks.
Coordinates are fractions of the picture with the origin at top left. Supply
timestamps in milliseconds to the tracker, in order.

The example follows a single detection over two frames. For more, see
[motion detection](motion_tests.blood), [image preparation](prepare_tests.blood)
and [tracking and zones](follow_tests.blood). The package also decodes supported
detector outputs, aligns faces and compares embeddings. You supply pixels and
model outputs. No model, native runtime or network access is required.

Run [the example](example/main.blood) with `make example`. Expected output

```text
Tracks after two frames: 1
```

## Checks

`make check` runs type checking, lint, tests and the example. `make outside`
checks the current commit in a separate project. After a release, `make installed`
installs the tagged dependency in an empty package cache and checks its output.

## License

[MIT](LICENSE).
