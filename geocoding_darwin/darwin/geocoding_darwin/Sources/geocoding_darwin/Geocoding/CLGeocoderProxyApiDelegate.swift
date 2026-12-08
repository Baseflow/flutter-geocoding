import CoreLocation
import Contacts

/// ProxyApi implementation for `CLGeocoder`.
///
/// This class may handle instantiating native object instances that are attached to a Dart instance
/// or handle method calls on the associated native class or an instance of that class.
class CLGeocoderProxyApiDelegate: PigeonApiDelegateCLGeocoder {
    func pigeonDefaultConstructor(pigeonApi: PigeonApiCLGeocoder) throws -> CLGeocoder {
        return CLGeocoder()
    }

    func geocodeAddressString(pigeonApi: PigeonApiCLGeocoder, pigeonInstance: CLGeocoder, address: String, locale: LocaleWrapper?, completion: @escaping (Result<[CLPlacemark]?, any Error>) -> Void) {
        pigeonInstance.geocodeAddressString(address, in: nil, preferredLocale: locale?.value, completionHandler: completionHandler(for: pigeonApi, completion: completion))
    }

    func geocodePostalAddress(pigeonApi: PigeonApiCLGeocoder, pigeonInstance: CLGeocoder, postalAddress: CNPostalAddress, locale: LocaleWrapper?, completion: @escaping (Result<[CLPlacemark]?, any Error>) -> Void) {
        pigeonInstance.geocodePostalAddress(postalAddress, preferredLocale: locale?.value, completionHandler: completionHandler(for: pigeonApi, completion: completion))
    }

    func reverseGeocodeLocation(pigeonApi: PigeonApiCLGeocoder, pigeonInstance: CLGeocoder, location: CLLocation, locale: LocaleWrapper?, completion: @escaping (Result<[CLPlacemark]?, any Error>) -> Void) {
        pigeonInstance.reverseGeocodeLocation(location, preferredLocale: locale?.value, completionHandler: completionHandler(for: pigeonApi, completion: completion))
    }

    private func completionHandler(
        for pigeonApi: PigeonApiCLGeocoder,
        completion: @escaping (Result<[CLPlacemark]?, any Error>) -> Void
    ) -> ([CLPlacemark]?, (any Error)?) -> Void {
        // Drop replies after engine detach so Pigeon's codec doesn't read an unowned, deallocated registrar.
        return { [weak registrar = pigeonApi.pigeonRegistrar] placemarks, error in
            guard let registrar = registrar, !registrar.ignoreCallsToDart else { return }
            withExtendedLifetime(registrar) {
                if let error = error {
                    completion(.failure(PigeonError(code: "GeocodeAddressError", message: "Failed to geocode address.", details: error as NSError)))
                    return
                }
                completion(.success(placemarks))
            }
        }
    }
}
