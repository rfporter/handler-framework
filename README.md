# Handler Framework
Simple QMH-based framework with a sprinkle of OOP.

The intention behind this framework is to give some structure to your small to medium sized application.
Break the application into separate, loosely coupled, modules - lets call them handlers.
Less intimidating to junior developers than OOP frameworks like Actor Framework
Familiar queued state machine architecture.
Standardized startup, shutdown, error handling and reporting.

Use of Tag Engine is encouraged as an event-based public API for handlers.

Templates to get started quickly.

## Features

* **Handlers**: each module is a child class of the Handler class, running its own queued message handler with a command queue and a Stop Event.
* **Standard life cycle**: Pre-Launch Init, Launch Process, Process and Destruct. A handler that fails to initialize is never launched.
* **Handler Manager**: a registry of all handlers. Look a handler up by name, or stop one or all of them gracefully with a timeout.
* **STD Message Engine**: application-wide STDOUT (printf-style, filtered by verbosity) and STDERR (errors) messages, broadcast as user events.
* **Standard error handling**: every handler forwards its errors to STDERR with its name and current case.
* **Templates**: Process_Template.vi for a handler's Process VI, UI_Template.vi for a UI loop.
* **Tag Engine integration**: handlers publish their public API as tags.

This library is open source and licensed under BSD 2-Clause.

## Requirements

* LabVIEW 2020 or later
* [Tag Engine](https://github.com/rfporter/tag-engine) v2.2.0.1 or later
* [JSONtext](https://www.vipm.io/package/jdp_science_jsontext/) v1.9.1.125 or later

## Installation

Install the vip package using VI Package Manager. The VIs are on the **Functions > Addons > Handler Framework** palette.

## Development Environment

Handler framework is developed on LabVIEW 2020 (32-bit).

It should be compatible with later versions of LabVIEW and 64-bit. 

## Getting Started

1. The main VI calls **App Initialize** at startup.
2. For each module, create a child class of the Handler class, override **Process** starting from `Process_Template.vi`, and override **Build Tags** to create its tags.
3. Launch each handler with **Pre-Launch Init** (with a unique name) followed by **Launch Process**, with the error wired through.
4. Send a handler commands with **Lookup Handler** and **Enqueue**, or use its tags.
5. The main VI calls **App Shutdown** when the application stops.

The user manual (`UserManual/Handler Framework User Manual.pdf`) describes the concepts and every VI on the palette.

## STD Message Engine

The STD Message Engine provided two globally accessible message types.

These messages are broadcast via User Events.

STDERR: Standard Error Message

- Source: Who is generating the message. Default is the call chain, recommended is the handler name. 
- State: Typically set to the name of the case in the handler that generated the error.
- Timestamp: Time of message broadcast.
- Error: Error cluster containing the error information.

STDERR message is sent by calling Send STDERR Message VI.

STDOUT: Standard Output Message (think printf() in C)

The message contains:

- Source: Who is generating the message. Default is the call chain, recommended is the handler name.
- Type: Type of the message, for example, DEBUG, or WARNING. Default is GENERAL. This field can be used
for filtering messages.
- Message: Message string.
- Timestamp: Time of message broadcast.
- Verbosity Level: Default 2 (Info Message)

STDOUT message is sent by calling Send STDOUT Message VI.

### Verbosity Level

Verbose level is an integer value that is checked against the global verbosity threshold
to determine if a STDIO message will be broadcast.

The verbosity threshold can be set using Set Verbosity VI.

The recommended default level is 1.

The verbosity level of a message is specified at Send STDOUT Message VI. The message is broadcast only
if the Verbosity Threshold is greater than or equal to the Verbosity Level of the message. 

Example Verbose Levels

0) Critical Message
1) Important Message
2) Info message
3) Debug message

### STD Events

Event references for STDOUT and STDERR are available from Get Events VI.

Register these events to an event structure to listen for the broadcast STDOUT and STDERR messages.

## Tag Engine

Although not required, it is recommended that handlers use the Tag Engine as their public API.

## Command Queue

Every handler is equipped with its own Command Queue. The data type of the queue element is a cluster of command string and variant data.

The queue is initialized with one init command to get the handler's message processing loop started.

## Shutdown Event

Every handler is equipped with its own Shutdown user event. The Handler Manager Engine will trigger this user event to stop the handler.

## Handler Manager Engine

Every Handler is registered to the Handler Manager Engine before launch.

The handler manager engine holds the command queues and shutdown events of all handlers. This is primarily used for stopping the handlers gracefully on shutdown.

## Handler Class

Pre-Launch Init
- Create the Stop Event for the handler
- Create the command queue of the handler
- Register the handler with the Handler Manager
- Build the handler's tags

Process VI
- Contains the message handling loop
- Use the template to get started

Error Handler
- Called at the end of every message loop iteration
- Sends any error to STDERR, with the handler's name as Source and its current case as State, then clears it so the loop keeps running
- Override it to add handler-specific error handling

Launch Process
- Optionally asynchronously call the process VI using Launch Process VI
- Otherwise the process VI can be dropped into the block diagram directly

## Error Codes

| Code | Meaning | Returned by |
|---|---|---|
| 538000 | Handler not found | Lookup Handler, Stop Handler |
| 538001 | Timed out waiting for handlers to stop | Stop Handler, Stop All Handlers |
| 538003 | A handler with that name is already registered | Register Handler, Pre-Launch Init |
| 538005 | Unknown command | Process_Template.vi, UI_Template.vi |

## Known Issues

* The framework's data (Handler Manager, STD Message Engine, Tag Engine) lives in data value references. When the VI hierarchy that created them leaves memory, so do they. Call App Initialize from the VI that runs for the life of the application.
* Handlers are expected to stop only when the Handler Manager asks them to (Stop Handler or Stop All Handlers). A handler that stops on its own stays registered until one of them runs.

## Support

Contact Porter on LAVA (https://lavag.org) or NI Forums (https://forums.ni.com/)

## Setting Up the Development Environment

To work on Handler Framework itself (not just use it), set up a Windows PC as follows. The versions are the ones the project is currently developed with; newer versions should work.

1. **LabVIEW 2020 SP1** (32-bit). The project is saved in LabVIEW 2020, so don't save it in a newer version.
2. **VI Package Manager (VIPM)**, to install the packages below and to build the Handler Framework package from `Handler Framework.vipb`.
3. Install these packages into LabVIEW 2020 with VIPM:

   | Package | Version | Used for |
   |---|---|---|
   | Tag Engine | 2.2.0.1 | Runtime dependency |
   | JSONtext (JDP Science) | 1.9.1.125 | Runtime dependency (through Tag Engine) |
   | G-CLI (Wiresmith Technology) | 3.0.1.98 | Running Antidoc from the command line; installs `g-cli.exe` in `C:\Program Files\G-CLI\bin` |
   | Antidoc (Wovalab) | 3.3.2.887 | Project documentation |
   | Antidoc add-on: LabVIEW Project documentation | 3.3.0.411 | Project documentation |
   | Antidoc CLI | 3.4.0.126 | Running Antidoc through G-CLI |
   | AsciiDoc for LabVIEW (Wovalab) | 1.12.1.492 | Rendering the docs; installs the Ruby, Asciidoctor and Asciidoctor PDF used by `build-docs.rb` |

   VIPM installs the packages these depend on.
4. **Antidoc settings:** create `%USERPROFILE%\Documents\LabVIEW Data\Antidoc\Antidoc.ini` as described under [Prerequisites](#prerequisites) in Building the Documentation.
5. **Git**, to clone the repository. The scripts don't depend on where it is cloned.

Don't install the Handler Framework package itself into the LabVIEW used for development. Its VIs have the same names and library as the project's, so LabVIEW could load the installed copies instead of the ones in the repository.

To check the setup, open `Handler Framework.lvproj` (no missing dependencies should be reported), close it, then [build the documentation](#building-the-documentation).

## Building the Documentation

The documentation has two parts:

* **Project documentation** in `Antidoc-Output/` (`Handler Framework.html` and `Handler Framework.pdf`), generated from the project by [Antidoc](https://wovalab.gitlab.io/open-source/docs/antidoc/latest/).
* **User manual** in `UserManual/Handler Framework User Manual.pdf`, built from the hand-written chapters in `UserManual/src/` and a palette reference generated from the functions palette in `Handler Framework.vipb`.

Both show the version of the Source Distribution build spec in `Handler Framework.lvproj`, and both are built from the VI descriptions, so fix wording in the VIs.

### Prerequisites

* LabVIEW 2020 with Antidoc and its CLI add-on (from VIPM)
* AsciiDoc for LabVIEW (from VIPM), which installs the Ruby and Asciidoctor that the scripts use
* G-CLI
* An Antidoc settings file, `%USERPROFILE%\Documents\LabVIEW Data\Antidoc\Antidoc.ini`, containing the following, so that the cover page shows the package version and author:

  ```ini
  [Custom Attributes]
  version-label=Version
  author=Ryan Porter
  revremark!=
  ```

### Building

1. Close `Handler Framework.lvproj` in LabVIEW. Antidoc reads an open project from memory, so unsaved or on-disk changes would be missed.
2. Run `build-docs.cmd` from the project folder (or double-click it in Explorer).

The script builds the Antidoc HTML, then the Antidoc PDF, then the user manual, and stops with an error if any step fails. Options:

| Option | Effect |
|---|---|
| `--only-antidoc` | Build only the project documentation |
| `--only-manual` | Build only the user manual (needs the connector pane images in `Antidoc-Output/Images` from an earlier Antidoc run) |
| `--formats html,pdf` | Antidoc formats to render (default: both) |
| `--lv-ver 2020` | LabVIEW version G-CLI uses (default: 2020) |

To build or check only the user manual, run `UserManual\build-manual.cmd`; `--render html` writes HTML and `--render none` checks the document without writing it.

Regenerate the documentation after changing VI descriptions, adding or removing VIs, or changing the palette, and commit `Antidoc-Output/` together with the code change.

## Building a Release

Build a release in this order, so that the package contains up-to-date documentation. Paths are relative to the repository folder.

1. **Set the version.** Use the same version in both places:
   * the **Source Distribution** build spec in `Handler Framework.lvproj` (Properties > Version Information). The documentation takes its version from here.
   * `Handler Framework.vipb` (open it in VIPM; the version is at the top of the build window).
2. **Build the documentation.** Close `Handler Framework.lvproj` in LabVIEW, then run `build-docs.cmd` (see [Building the Documentation](#building-the-documentation)). Check that the covers of `Antidoc-Output/Handler Framework.pdf` and `UserManual/Handler Framework User Manual.pdf` show the new version.
3. **Build the Source Distribution.** Delete `../builds/Handler Framework/Source Distribution` if it exists, so files removed from the project don't stay in the package. Open `Handler Framework.lvproj`, right-click **Build Specifications > Source Distribution** and select **Build**.
4. **Build the VIPM package.** Open `Handler Framework.vipb` in VIPM and click **Build**. It packages the Source Distribution output (not the project folder), with the functions palette defined in the `.vipb`.
5. **Test the package.** Install it with VIPM in a LabVIEW that isn't used for development, and check the palette and the templates.
6. **Commit and tag.** Commit the version change and the regenerated `Antidoc-Output/`, and tag the commit with the version.
