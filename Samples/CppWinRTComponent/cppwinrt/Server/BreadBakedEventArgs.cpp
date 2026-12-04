#include "pch.h"
#include "BreadBakedEventArgs.h"
#include "BreadBakedEventArgs.g.cpp"

namespace winrt::Microsoft::SDKSamples::Kitchen::implementation
{
    winrt::Microsoft::SDKSamples::Kitchen::Bread BreadBakedEventArgs::Bread()
    {
        return bread_;
    }
}
