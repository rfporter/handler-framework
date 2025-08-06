# Handler Framework
Simple QMH-based framework with a sprinkle of OOP.

The intention behind this framework is to give some structure to your small to medium sized application.
Break the application into separate, loosely coupled, modules - lets call them handlers.
Less intimidating to junior developers than OOP frameworks like Actor Framework
Familiar queued state machine architecture.
Standardized startup, shutdown, error handling and reporting.

Use of Tag Engine is encouraged as an event-based public API for handlers.

Templates to get started quickly.

## Development Environment

Handler framework is developed on LabVIEW 2020 (32-bit).

It should be compatible with later versions of LabVIEW and 64-bit. 

## STD Message Engine

The STD Message Engine provided two globally accessible message types.

These messages are broadcast via User Events.

STDERR: Standard Error Message

- Source: Who is generating the message. Default is the call chain, recommended is the hanlder name. 
- State: Typically set to the name of the case in the handler that generated the error.
- Timestamp: Time of message broadcast.
- Error: Error cluster containing the error information.

STDERR message is sent by calling Send STDERR Message VI.

STDOUT: Standard Output Message (think printf() in C)

The message contains:

- Source: Who is generating the message. Default is the call chain, recommended is the hanlder name.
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

The recomended default level is 1.

The verbosity level of a message is specified at Send STDOUT Message VI. The message is boradcast only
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

Although not required, it is recommended that handlers use the Tag Engine as thier public API.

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


Launch Handler
- Optionally asynchrolously call the process VI using Launch Handler VI
- Otherwise the process VI can be dropped into the block diagram directly

## Building the VIP Package

- Run the source distribution build specifification.
- Open Handler Framework.vipb in VI Package Manager
- Build the package.

