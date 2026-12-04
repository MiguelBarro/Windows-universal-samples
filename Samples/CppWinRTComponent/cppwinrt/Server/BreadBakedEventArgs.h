#pragma once
#include "BreadBakedEventArgs.g.h"

namespace winrt::Microsoft::SDKSamples::Kitchen::implementation
{
    struct BreadBakedEventArgs : BreadBakedEventArgsT<BreadBakedEventArgs>
    {
        BreadBakedEventArgs(winrt::Microsoft::SDKSamples::Kitchen::Bread const& bread)
            : bread_(bread)
        {
        }

        winrt::Microsoft::SDKSamples::Kitchen::Bread Bread();

    private:
        winrt::Microsoft::SDKSamples::Kitchen::Bread bread_ { nullptr };
    };
}
