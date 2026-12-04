#pragma once
#include "Bread.g.h"

// #include <string>

namespace winrt::Microsoft::SDKSamples::Kitchen::implementation
{
    struct Bread : BreadT<Bread>
    {
        Bread(hstring const& flavor)
            : flavor_(flavor)
        {
        };

        hstring Flavor();

    private:
        std::wstring flavor_;
    };
}
