#pragma once
#include "Oven.g.h"

namespace winrt::Microsoft::SDKSamples::Kitchen::implementation
{
    struct Oven : OvenT<Oven>
    {
        Oven() = default;

        Oven(winrt::Microsoft::SDKSamples::Kitchen::Dimensions const& dimensions);
        void ConfigurePreheatTemperature(winrt::Microsoft::SDKSamples::Kitchen::OvenTemperature const& temperature);
        void BakeBread(hstring const& flavor);
        winrt::event_token BreadBaked(winrt::Windows::Foundation::TypedEventHandler<winrt::Microsoft::SDKSamples::Kitchen::Oven, winrt::Microsoft::SDKSamples::Kitchen::BreadBakedEventArgs> const& handler);
        void BreadBaked(winrt::event_token const& token) noexcept;
        double Volume();

    private:
        winrt::event<Windows::Foundation::TypedEventHandler<Kitchen::Oven, Kitchen::BreadBakedEventArgs>> breadBaked_;
        winrt::Windows::System::Threading::ThreadPoolTimer timer_ { nullptr };
        Dimensions dims_ = { 1.0, 1.0, 1.0 };
        OvenTemperature temperature_ = OvenTemperature::Medium;
    };
}
namespace winrt::Microsoft::SDKSamples::Kitchen::factory_implementation
{
    struct Oven : OvenT<Oven, implementation::Oven>
    {
    };
}
