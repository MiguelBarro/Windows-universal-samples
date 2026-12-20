#include "pch.h"
#include "winrt/base.h"

#include <module.g.cpp>

using namespace winrt;
using namespace Windows::ApplicationModel::Core;

struct ExeServerGetActivationFactory
    : implements<ExeServerGetActivationFactory, Windows::Foundation::IGetActivationFactory>
{
    Windows::Foundation::IInspectable GetActivationFactory(param::hstring const& activatableClassId) const
    {
        hstring name{ activatableClassId };
        return { winrt_get_activation_factory(name), take_ownership_from_abi };
    }
};

int WinMain() try
{
    init_apartment();
    auto activationFactory = make<ExeServerGetActivationFactory>();
    auto getActivation = activationFactory.as<Windows::Foundation::IGetActivationFactory>();
    CoreApplication::RunWithActivationFactories(getActivation);
    return 0;
}
catch (...)
{
    return winrt::to_hresult();
}
