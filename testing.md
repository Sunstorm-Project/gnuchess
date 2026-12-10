# GNU Chess 6.3.0 on Solaris 7 SPARC

The r2 SVR4 package installed with dependency checks enabled on an emulated SPARCstation 4. Solaris pkgadd detected the missing GCC C++ runtime (SSTlstdc). After installing that runtime, pkgadd installed SSTgchss and pkgchk passed.

With an empty home directory and the Sunstorm libsolcompat 1.0.1 shared library, the installed gnuchess executable completed XBoard protocol version 2 negotiation and answered `ping 42` with `pong 42`.
