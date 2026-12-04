#include "pch.h"
#include "Bread.h"
#include "Bread.g.cpp"

namespace winrt::Microsoft::SDKSamples::Kitchen::implementation
{
    hstring Bread::Flavor()
    {
        return hstring{ flavor_ };
    }
}
