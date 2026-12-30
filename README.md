# vision

Process images, detect motion and track objects in pure Blood.

## Install

```sh
blood pkg add github:rvben/vision.blood@v0.1.1 --name vision
```

This workspace uses Blood 0.0.23.

## Usage

Feed a sequence of detections into `track` to associate objects across frames.
Use `Tracker.tracks` to inspect live tracks, including tentative tracks.
Coordinates are fractions of the picture with the origin at top left. Supply
timestamps in milliseconds to the tracker, in order.

The tracker compares motion, overlap, width and height. It favors the same
label when similar objects overlap, but a change from car to truck can still
keep the same ID. IDs can change when objects cross or disappear. Check `missed` to
distinguish a predicted position from a detection in the current frame.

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

For quick reruns, use `make test-cached TEST_DB="$HOME/.cache/vision.blood/tests"`.
Keep this database private to one trusted checkout at a stable path.
Blood can reuse passing results for unchanged tests.

`make check` runs type checking, lint, all tests and the example. `make outside`
checks the current commit in a separate project. After a release, `make installed`
installs the tagged dependency in an empty package cache and checks its output.

## Try another compiler

From the repository root, run the checks and [example](example/main.blood)
with a specific Blood executable. Use an absolute path to the unpacked compiler.

```sh
make compat BLOOD=/path/to/blood
```

The target prints the compiler version, ignores workspace toolchain pins for this
run and reruns the tests without cached verdicts.

## Related Blood libraries

- [onnx.blood](https://github.com/rvben/onnx.blood) Run float32 models with an installed copy of ONNX Runtime.
- [h264.blood](https://github.com/rvben/h264.blood) Decode progressive H.264 video into YCbCr planes in pure Blood.
- [rtsp.blood](https://github.com/rvben/rtsp.blood) Negotiate camera streams and parse RTSP, SDP and RTP packets.
- [onvif.blood](https://github.com/rvben/onvif.blood) Discover cameras, request stream URLs and control pan, tilt and zoom.
- [mqtt.blood](https://github.com/rvben/mqtt.blood) Publish events and subscribe to commands over MQTT 3.1.1.
- [bitstream.blood](https://github.com/rvben/bitstream.blood) Read H.264 and H.265 picture headers for hardware decoding.
- [rtc.blood](https://github.com/rvben/rtc.blood) Send media over WebRTC with an experimental transport.

## License

[MIT](LICENSE).
