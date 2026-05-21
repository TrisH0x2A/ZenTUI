# Display & Indicator Components

Use these to show status, progress, and alerts without taking user input.

## `Gauge`
A progress bar that fills up from 0 to 100%. Color changes as it fills.

```zenc
let gauge = Gauge::new(40).with_color(50, 200, 100);
gauge.view(0.75); // Renders 75% full
```

## `Slider`
Similar to a gauge but visually represents a draggable knob between a `min` and `max` value.

## `Badge` & `Tag`
Small inline pills of color for labels.
```zenc
let badge = Badge::new("SUCCESS").bg(50, 200, 100);
```

## `Alert`
A full width banner for notifications (Info, Warning, Error).

## `Modal`
A pop-up dialog box that draws over the UI with action buttons. (Requires you to conditionally render it on top of your layout).
