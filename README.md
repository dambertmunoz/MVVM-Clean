# UIKit MVVM Clean Architecture Demo

Sample UIKit project that demonstrates MVVM, coordinator navigation, service/repository boundaries, storyboard/xib instantiation helpers, and a small design-system style custom view.

The original purpose was to show how to instantiate view controllers from storyboards and xibs. The stronger technical value is the separation between UI, view model, service, repository, and model layers in a legacy-friendly UIKit codebase.

## What This Project Shows

- MVVM screen state through `CarViewModel`.
- Coordinator navigation from the car list screen into a detail screen.
- Service and repository protocols for data access.
- Alamofire-backed remote request flow.
- Xib/storyboard helpers for reusable UIKit instantiation.
- Custom UI component example with `AlkemyCarDataView`.
- Integration with CocoaPods dependencies such as Alamofire, AndesUI, MLCardDrawer, and PureLayout.

## Architecture

```text
CarViewController
  -> CarViewModel
      -> CarService
          -> CarRepository
              -> Alamofire

CarViewCoordinator
  -> CarDetailViewController
      -> CarDetailViewModel
```

## Main Modules

| Path | Responsibility |
| --- | --- |
| `ExampleViewController/UI/Controllers` | UIKit screens and coordinator flow |
| `ExampleViewController/ViewModel` | View-model state and actions |
| `ExampleViewController/Domain` | Service protocol and orchestration |
| `ExampleViewController/Data` | Repository and network error mapping |
| `ExampleViewController/UIComponents` | Reusable xib-backed UI components |
| `ExampleViewController/Util` | UIKit instantiation and JSON helpers |

## Technical Notes

- The view controller now talks to the view model instead of reaching directly into the service.
- Network request failures are represented explicitly through `NetworkError.requestFailed`.
- UI updates from async list loading are dispatched back to the main queue.
- The add-car confirmation uses a standard alert, which is safer across iPhone and iPad presentations than an unanchored action sheet.

## Running The Project

```sh
pod install
open ExampleViewController.xcworkspace
```

Select the `ExampleViewController` scheme and run on an iOS simulator.

## Why This Repo Exists

This is a compact UIKit architecture sample, not a production car marketplace. It is useful for discussing:

- how view models should sit between controllers and services;
- how coordinators keep navigation out of view controllers;
- how repositories can isolate networking implementation details;
- how legacy UIKit apps can still keep testable boundaries.

## Author

Dambert Muñoz

Email: [dmsantillana2705@gmail.com](mailto:dmsantillana2705@gmail.com)
