# Uncomment the next line to define a global platform for your project
# platform :ios, '9.0'

target 'Plasso_Plastics' do
  
  use_frameworks!
  pod 'Alamofire' , '~> 4.9.1'
  pod 'Kingfisher'
  pod 'IQKeyboardManagerSwift', '~> 6.5.0'
  pod 'BSImagePicker'
  pod 'KRProgressHUD'
  pod 'DropDown', '2.3.10'
  pod 'GoogleMaps', '~> 10.15'
  pod 'GooglePlaces', '~> 10.15'
  pod "UPCarouselFlowLayout"
  pod 'JXPageControl'
  pod 'SOTabBar'
  pod 'Cosmos', '~> 23.0'
  pod 'IBAnimatable'
  pod 'NVActivityIndicatorView/Extended'
  pod 'DBAttachmentPickerController'
  pod 'SKPhotoBrowser'
  pod 'Firebase/Analytics'
  pod 'Firebase/Messaging'
  pod 'Firebase/Crashlytics'
  pod 'Firebase/Core'



end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      if config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'].to_f < 18.0
        config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '15.0'
      end
    end
  end
end
