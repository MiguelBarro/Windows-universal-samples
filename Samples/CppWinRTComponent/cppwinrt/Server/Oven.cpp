#include "pch.h"
#include "Bread.h"
#include "BreadBakedEventArgs.h"
#include "Oven.h"
#include "Oven.g.cpp"

// #include <chrono>

namespace winrt::Microsoft::SDKSamples::Kitchen::implementation
{
    Oven::Oven(winrt::Microsoft::SDKSamples::Kitchen::Dimensions const& dimensions)
        : dims_(dimensions)
    {
    }

    void Oven::ConfigurePreheatTemperature(winrt::Microsoft::SDKSamples::Kitchen::OvenTemperature const& temperature)
    {
        if (temperature >= OvenTemperature::Low && temperature <= OvenTemperature::High)
            temperature_ = temperature;
        else
            throw hresult_error(E_INVALIDARG, hstring(L"Temperature is out of range. The temperature should be low, medium, or high."));
    }

    void Oven::BakeBread(hstring const& flavor)
    {
        using namespace std::chrono_literals;

        std::chrono::milliseconds preheatTime;

        // Determine how long we need to wait for the oven to get to temperature
        switch (temperature_)
        {
        case OvenTemperature::Low:
            preheatTime = 100ms;    // preheat time to 100ms
            break;

        case OvenTemperature::Medium:
            preheatTime = 200ms;    // preheat time to 200ms
            break;

        case OvenTemperature::High:
            preheatTime = 300ms;    // preheat time to 300ms
            break;

        default:
            throw hresult_error(
                    E_INVALIDARG,
                    hstring(L"Temperature is out of range. The temperature should be low, medium, or high."));
        }

        Kitchen::Bread bread { make<Bread>(flavor) };
        Kitchen::BreadBakedEventArgs args{ make<BreadBakedEventArgs>(bread) };

        // To avoid in-proc issues, we will raise the events on the same thread (ASTA)
        // which calls the Oven::BakeBread method
        apartment_context ctx;

        winrt::Windows::System::Threading::ThreadPoolTimer::CreateTimer(
            [=, this](winrt::Windows::System::Threading::ThreadPoolTimer const&) -> winrt::fire_and_forget
            {
                // Move to the original context
                co_await ctx;

                breadBaked_(*this, args);
            },
            preheatTime);
    }

    winrt::event_token Oven::BreadBaked(winrt::Windows::Foundation::TypedEventHandler<winrt::Microsoft::SDKSamples::Kitchen::Oven, winrt::Microsoft::SDKSamples::Kitchen::BreadBakedEventArgs> const& handler)
    {
        return breadBaked_.add(handler);
    }

    void Oven::BreadBaked(winrt::event_token const& token) noexcept
    {
        breadBaked_.remove(token);
    }

    double Oven::Volume()
    {
        return dims_.Height * dims_.Width * dims_.Depth;
    }
}
