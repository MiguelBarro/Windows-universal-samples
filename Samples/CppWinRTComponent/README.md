---
page_type: sample
languages:
- cppwinrt
products:
- windows
- windows-uwp
urlFragment: CppWinRTComponent
extendedZipContent:
- path: SharedContent
  target: SharedContent
- path: LICENSE
  target: LICENSE
description: "Shows how to create either an in-process or out-process component in C++ using C++/WinRT that is consumed in C++/WinRT
---

<!---
   category: PlatformArchitecture
  samplefwlink: http://go.microsoft.com/fwlink/p/?LinkId=620630
--->

# C++/WinRT component authoring sample

Shows how to create an in-process or out-process component in C++ using C++/WinRT that is consumed in C++/WinRT.

**Note** The Windows universal samples require Visual Studio to build and Windows 10 to execute.
 
To obtain information about Windows 10 development, go to the [Windows Dev Center](http://go.microsoft.com/fwlink/?LinkID=532421)

To obtain information about Microsoft Visual Studio and the tools for developing Windows apps, go to [Visual Studio](http://go.microsoft.com/fwlink/?LinkID=532422)

## Related topics

### Related Samples

* [WRLInProcessWinRTComponent](/Samples/WRLInProcessWinRTComponent)  contains an in-process Windows Runtime component
  written in C++ using the Windows Runtime C++ Template Library (WRL).
* [WRLOutOfProcessWinRTComponent](/Samples/WRLOutOfProcessWinRTComponent)  contains an out-of-process Windows Runtime
  component written in C++ using the Windows Runtime C++ Template Library (WRL).
* [LinguisticServices](/Samples/LinguisticServices/) contains an in-process Windows Runtime component written in C++/WinRT.

## System requirements

**Client:** Windows 10

**Server:** Windows Server 2016 Technical Preview

**Phone:** Windows 10

## Build the sample

1. Clone or download the sample repository to your local machine. If you downloaded the repository as a zip file, unzip
   the repository to a suitable location on your local machine.
2. Start Microsoft Visual Studio and select **File** \> **Open** \> **Project/Solution**.
3. Starting in the folder where you unzipped the samples, go to the Samples subfolder, then the subfolder for this specific sample, then the subfolder for your preferred language (C++, C#, or JavaScript). Double-click the Visual Studio Solution (.sln) file.
4. Press Ctrl+Shift+B, or select **Build** \> **Build Solution**.

## Run the sample

The next steps depend on whether you just want to deploy the sample or you want to both deploy and run it.

### Deploying the sample

- Select Build > Deploy Solution. 

### Deploying and running the sample

- To debug the sample and then run it, press F5 or select Debug >  Start Debugging. To run the sample without debugging, press Ctrl+F5 or selectDebug > Start Without Debugging. 
