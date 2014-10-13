* **[Using the C library with pkg-config](#using-the-c-library-with-pkg-config)**
* **[Using the C library in Visual Studio (Windows)](#using-the-c-library-in-visual-studio-windows)**
* **[Using the framework in Mac OS X](#using-the-framework-in-mac-os-x)**
* **[Fortran bindings (Linux and Mac OS X)](#fortran-bindings-linux-and-mac-os-x)**
* **[Python bindings](#python-bindings)**
* **[Perl bindings (Linux and Mac OS X)](#perl-bindings-linux-and-mac-os-x)**
* **[IDL bindings](#idl-bindings)**
* **[Lua bindings (Linux and Mac OS X)](#lua-bindings-linux-and-mac-os-x)**
* **[Java bindings (Linux and Mac OS X)](#java-bindings-linux-and-mac-os-x)**
* **[.NET bindings (Windows only)](#net-bindings-windows-only)**
* **[Ruby bindings (Linux and Mac OS X)](#ruby-bindings-linux-and-mac-os-x)**
* **[PHP bindings (Linux and Mac OS X)](#php-bindings-linux-and-mac-os-x)**
* **[Matlab bindings](#matlab-bindings)**
* **[Mathematica bindings](#mathematica-bindings)**
* **[Command-line interface](#command-line-interface)**
* **[Using xraylib: examples](#using-xraylib-examples)**

## Using the C library with pkg-config 

The source code contains a pkg-config file that will facilitate the use of xraylib in combination with your own software, written in C, C++ or Objective-C.
For example, you can compile program.c as follows:

> ``gcc `pkg-config --cflags libxrl` program.c `pkg-config --libs libxrl` ``

This approach makes sure that the preprocessor finds the right headers and that the linker finds the library.
Include the xraylib headers with:

> `#include <xraylib.h>`

Depending on the installation location of the library, it may be necessary to change the LD_LIBRARY_PATH and/or DYLD_LIBRARY_PATH environment variables. On some Linux systems it is also possible to add a file containing the xraylib library location to the /etc/ld.so.conf.d directory and running ldconfig if linking errors appear at runtime.
If xraylib was installed using our RPM or DEB packages, the required pkg-config file will only be available if the development package was also installed.
Use the PKG_CONFIG_PATH variable if the pkg-config file is not picked up: this will probably be the case when compiling from source and using the default installation prefix.

pkg-config may also be used on the Windows platform, provided xraylib is compiled from source (usually with the MinGW compiler or using Cygwin).

## Using the C library in Visual Studio (Windows)

Open the property pages of your project. Go to *Configuration Properties* &rarr; *C/C++* &rarr; *General*.
Add the Include folder of your xraylib installation to the *Additional IncludeDirectories* key.
With this, you should have access to the headers of xraylib when adding the following line to your C/C++ program:

> `#include <xraylib.h>`

In order to have successful linking to the xraylib dll, go in the property pages of your project to *Configuration Properties* &rarr; *Linker* &rarr; *General*, and add the location of the Lib folder of your xraylib installation to the *Additional Library Directories* key.
The library itself can be specified from *Configuration Properties* &rarr; *Linker* &rarr; *Input*: add libxrl-7.lib to *Additional Dependencies*.

## Using the framework in Mac OS X

After installing the framework in /Library/Frameworks, you may link to it from within your Xcode application, or from the commandline:

> `clang -framework xraylib -o test test.c`

Include the header as:

> `#import <xraylib/xraylib.h>`

## Fortran bindings

In order to compile the xraylib Fortran bindings, it is necessary that the configure script finds a Fortran compiler on the system that supports the C interoperability features of the Fortran 2003 standard. Compilers known to do the job include: gfortran (starting with 4.4) , Intel Fortran and Sun Studio 12 .
Similar to the C library, it is possible to link in the Fortran bindings using a pkg-config file. Use the following syntax:

> ``gfortran `pkg-config --cflags libxrlf03` program.f90 `pkg-config --libs libxrlf03` ``

In order to gain access to the xraylib module, include the following line in your Fortran source code:
> `USE :: xraylib`

## Python bindings

To include the xraylib python module in your own scripts add the following line:

> `import xraylib`

xraylib 3.1.0 introduced an alternative implementation of the Python bindings, in which the arguments and return values are in fact [numpy](www.numpy.org) arrays (currently not supported on Windows). This is recommended whenever large amounts of calls to xraylib are required and performance becomes critical. This module, generated with [Cython](www.cython.org) may be loaded from your script with:

> `import xraylib_np`

Our testresults have shown that using this module one can obtain virtually identical performance as when using native C-code, or around 60 % faster compared to the default SWIG-generated bindings. The numpy based module does not export all functions from xraylib: those using strings and structs are not covered.

Both the default (SWIG generated) and the numpy (Cython generated) modules can be used alongside each other.

Depending on the install location of xraylib, it may be necessary to adjust the PYTHONPATH environment variable.

## Perl bindings (Linux and Mac OS X)

To include the xraylib perl module in your own scripts add the following line:

> `use xraylib;`

Depending on the install location of xraylib, it may be necessary to adjust the PERL5LIB environment variable.

## IDL bindings

To use the IDL bindings, update the IDL\_PATH and IDL\_DLM\_PATH environment variables to include ${prefix}/pro and ${prefix}/dlm respectively. If you want to take advantage of the xraylib constants, add the line
> `@xraylib`

to your IDL scripts or your IDL startup script .

## Lua bindings (Linux and Mac OS X)

In order to use the Lua bindings, update the LUA\_CPATH environment variable to include ${prefix}/lib/lua/x.y (with x.y corresponding to your version of lua), and include the following line in your lua code:

> `require("xraylib")`

## Java bindings (Linux and Mac OS X)

To load the xraylib bindings at runtime, include the line

> `System.loadLibrary("xraylib");`

in your java code. You may have to update the CLASSPATH environment variable to make sure that it points to the location of the xraylib class variables at compile and runtime.

## .NET bindings (Windows only)

The .NET Framework can be installed on computers running Microsoft Windows operating systems. It supports multiple programming languages, including C\#, VB.NET, C++/CLI, Pascal, Fortran and includes a large class library for that solves many common programming problems. Microsoft offers free versions of its Express Edition compilers from http://www.microsoft.com/express/
These were compiled using Visual Studio 2008 Standard and was built against .NET Framework Version 2. The binding consists of a single, mixed-mode assembly XrayLib.NET.dll written in C++/CLI. The assembly provides the interop between a managed XrayLib class and the native functions and types exposed by libxrl-7.dll. This combines the language interoperability of .NET with the performance of the native underlying functions.

A pre-built Release version of the assembly and an example program can be found in the bin folder together with a HTML Help v1 file.

To use XrayLib.NET.dll in Visual Studio:

1.  Right-click on your project in the Solution Explorer
2.  Click the References… menu item
3.  Click the Add New Reference… button in the dialog box
4.  Click the Browse tab of the Add Reference dialog box
5.  Navigate to the xraylib Lib folder and select the XrayLib.NET.dll file
6.  Click the OK buttons to add the assembly reference and close the dialog boxes
7.  Assuming you are using C\#, add the following line to the top of your source code file
    `using Science;`
8.  To create a instance of the XrayLib class that provides access to the XrayLib functionality, use the make the following call
    `XrayLib xl = XrayLib.Instance;`

The class uses the static property Instance to implement a singleton pattern so that only a single instance of the XrayLib class is created and can be used throughout your program.

## Ruby bindings (Linux and Mac OS X)

To include the xraylib ruby module in your own scripts add the following line:

> `require 'xraylib'`

Depending on the install location of xraylib, it may be necessary to adjust the RUBYLIB environment variable.

## PHP bindings (Linux and Mac OS X)

To include the xraylib PHP module in your own scripts add the following line:

> `include("xraylib.php");`

Furthermore, you may have to modify your `php.ini` file by updating it with a new extension:

> `extension=<path_to_xraylib.so>/xraylib.so`

and by modifying the include_path:

> `include_path=<path_to_xraylib.php>`

The PHP bindings have been used to generate the [online calculator](http://lvserver.ugent.be/xraylib-web).

## Matlab bindings

It was reported that the xraylib can be called (at least on Linux) by defining functions as in the following example:

    function A = atomicweight(Z)
    if libisloaded('libxrl') == 0
    loadlibrary('/usr/local/lib/libxrl.so',...
                '/usr/local/include/xraylib/xraylib.h')
    end
    A = calllib('libxrl','AtomicWeight',Z);
    end

Obviously, the exact path to the xraylib library and the header will depend on the installation.
Since the developers do not have access to a Matlab installation, these bindings are currently completely unsupported.

## Mathematica bindings

xraylib has been reported to be callable from Mathematica (on Windows) after executing the following series of commands:

    Needs["NETLink`"];
    UninstallNET[];
    InstallNET["Force32Bit"->True];
    dllLocation="C:\\SomeFolder\\PathToDLL\\libxrl-7.dll";

To load an xraylib function one needs to define each function separately, according to the prototypes defined in the [xraylib API](../wiki/The-xraylib-API-list-of-all-functions)

    CSPhoto = DefineDLLFunction["CS_Photo", dllLocation, "double", {"int", "double"}];
    CSFluorLineKissel = DefineDLLFunction["CS_FluorLine_Kissel", dllLocation,"double", {"int", "int", "double"}];
    FluorYield = DefineDLLFunction["FluorYield", dllLocation,"double", {"int", "int"}];

These functions may then be called as:

    CSPhoto[33, 15.00];
    CSFluorLineKissel[33, 0, 15.00];
    FluorYield[33, 0];

The Mathematica bindings are currently unsupported.

## Command-line interface

The command-line utility called `xraylib` will be installed in the bin subfolder of the requested installation path (default: /usr/local/bin). If your shell does not pick this up after the installation, update your PATH environment variable accordingly.

An example of usage (fluorescence line energy of Ca-Kalpha):

> `xraylib "LineEnergy(20,KA1_LINE)"`

Help can be requested:

> `xraylib -h`

## Using xraylib: examples

Examples demonstrating the usage of the C library and the bindings can be found in the example folder of the xraylib package. These examples will be compiled and executed when `make check` is invoked after `make` during the installation.

Two complete typical usage examples written in Fortran and Ruby can be found [here](../wiki/Code-examples)
