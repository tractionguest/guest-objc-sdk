#import "TGParkingApi.h"
#import "TGQueryParamCollection.h"
#import "TGApiClient.h"
#import "TGErrorsList.h"
#import "TGPaginatedParkingLotsList.h"
#import "TGPaginatedParkingStallsList.h"
#import "TGParkingLotAvailableStalls.h"


@interface TGParkingApi ()

@property (nonatomic, strong, readwrite) NSMutableDictionary *mutableDefaultHeaders;

@end

@implementation TGParkingApi

NSString* kTGParkingApiErrorDomain = @"TGParkingApiErrorDomain";
NSInteger kTGParkingApiMissingParamErrorCode = 234513;

@synthesize apiClient = _apiClient;

#pragma mark - Initialize methods

- (instancetype) init {
    return [self initWithApiClient:[TGApiClient sharedClient]];
}


-(instancetype) initWithApiClient:(TGApiClient *)apiClient {
    self = [super init];
    if (self) {
        _apiClient = apiClient;
        _mutableDefaultHeaders = [NSMutableDictionary dictionary];
    }
    return self;
}

#pragma mark -

-(NSString*) defaultHeaderForKey:(NSString*)key {
    return self.mutableDefaultHeaders[key];
}

-(void) setDefaultHeaderValue:(NSString*) value forKey:(NSString*)key {
    [self.mutableDefaultHeaders setValue:value forKey:key];
}

-(NSDictionary *)defaultHeaders {
    return self.mutableDefaultHeaders;
}

#pragma mark - Api Methods

///
/// Get available stalls for stall type
/// Gets a list of [ParkingLotAvailableStalls] entities.
///  @param parkingLotId  
///
///  @param stallType The type of stall to filter by. E.g., 'Compact', 'Standard', 'Electric', 'Handicapped' 
///
///  @param startDate The start date to filter by. E.g., '2024-06-13T15:30:00' 
///
///  @param endDate The end date to filter by. E.g., '2024-06-13T15:30:00' 
///
///  @param timezone The IANA timezone to be used if not provided in both start_date and end_date. E.g., 'America/Vancouver' (optional)
///
///  @returns NSArray<TGParkingLotAvailableStalls>*
///
-(NSURLSessionTask*) getParkingLotAvailableStallsWithParkingLotId: (NSString*) parkingLotId
    stallType: (NSString*) stallType
    startDate: (NSDate*) startDate
    endDate: (NSDate*) endDate
    timezone: (NSString*) timezone
    completionHandler: (void (^)(NSArray<TGParkingLotAvailableStalls>* output, NSError* error)) handler {
    // verify the required parameter 'parkingLotId' is set
    if (parkingLotId == nil) {
        NSParameterAssert(parkingLotId);
        if(handler) {
            NSDictionary * userInfo = @{NSLocalizedDescriptionKey : [NSString stringWithFormat:NSLocalizedString(@"Missing required parameter '%@'", nil),@"parkingLotId"] };
            NSError* error = [NSError errorWithDomain:kTGParkingApiErrorDomain code:kTGParkingApiMissingParamErrorCode userInfo:userInfo];
            handler(nil, error);
        }
        return nil;
    }

    // verify the required parameter 'stallType' is set
    if (stallType == nil) {
        NSParameterAssert(stallType);
        if(handler) {
            NSDictionary * userInfo = @{NSLocalizedDescriptionKey : [NSString stringWithFormat:NSLocalizedString(@"Missing required parameter '%@'", nil),@"stallType"] };
            NSError* error = [NSError errorWithDomain:kTGParkingApiErrorDomain code:kTGParkingApiMissingParamErrorCode userInfo:userInfo];
            handler(nil, error);
        }
        return nil;
    }

    // verify the required parameter 'startDate' is set
    if (startDate == nil) {
        NSParameterAssert(startDate);
        if(handler) {
            NSDictionary * userInfo = @{NSLocalizedDescriptionKey : [NSString stringWithFormat:NSLocalizedString(@"Missing required parameter '%@'", nil),@"startDate"] };
            NSError* error = [NSError errorWithDomain:kTGParkingApiErrorDomain code:kTGParkingApiMissingParamErrorCode userInfo:userInfo];
            handler(nil, error);
        }
        return nil;
    }

    // verify the required parameter 'endDate' is set
    if (endDate == nil) {
        NSParameterAssert(endDate);
        if(handler) {
            NSDictionary * userInfo = @{NSLocalizedDescriptionKey : [NSString stringWithFormat:NSLocalizedString(@"Missing required parameter '%@'", nil),@"endDate"] };
            NSError* error = [NSError errorWithDomain:kTGParkingApiErrorDomain code:kTGParkingApiMissingParamErrorCode userInfo:userInfo];
            handler(nil, error);
        }
        return nil;
    }

    NSMutableString* resourcePath = [NSMutableString stringWithFormat:@"/parking_lots/{parking_lot_id}/available_stalls"];

    NSMutableDictionary *pathParams = [[NSMutableDictionary alloc] init];
    if (parkingLotId != nil) {
        pathParams[@"parking_lot_id"] = parkingLotId;
    }

    NSMutableDictionary* queryParams = [[NSMutableDictionary alloc] init];
    if (stallType != nil) {
        queryParams[@"stall_type"] = stallType;
    }
    if (startDate != nil) {
        queryParams[@"start_date"] = startDate;
    }
    if (endDate != nil) {
        queryParams[@"end_date"] = endDate;
    }
    if (timezone != nil) {
        queryParams[@"timezone"] = timezone;
    }
    NSMutableDictionary* headerParams = [NSMutableDictionary dictionaryWithDictionary:self.apiClient.configuration.defaultHeaders];
    [headerParams addEntriesFromDictionary:self.defaultHeaders];
    // HTTP header `Accept`
    NSString *acceptHeader = [self.apiClient.sanitizer selectHeaderAccept:@[@"application/json"]];
    if(acceptHeader.length > 0) {
        headerParams[@"Accept"] = acceptHeader;
    }

    // response content type
    NSString *responseContentType = [[acceptHeader componentsSeparatedByString:@", "] firstObject] ?: @"";

    // request content type
    NSString *requestContentType = [self.apiClient.sanitizer selectHeaderContentType:@[]];

    // Authentication setting
    NSArray *authSettings = @[@"TractionGuestAuth"];

    id bodyParam = nil;
    NSMutableDictionary *formParams = [[NSMutableDictionary alloc] init];
    NSMutableDictionary *localVarFiles = [[NSMutableDictionary alloc] init];

    return [self.apiClient requestWithPath: resourcePath
                                    method: @"GET"
                                pathParams: pathParams
                               queryParams: queryParams
                                formParams: formParams
                                     files: localVarFiles
                                      body: bodyParam
                              headerParams: headerParams
                              authSettings: authSettings
                        requestContentType: requestContentType
                       responseContentType: responseContentType
                              responseType: @"NSArray<TGParkingLotAvailableStalls>*"
                           completionBlock: ^(id data, NSError *error) {
                                if(handler) {
                                    handler((NSArray<TGParkingLotAvailableStalls>*)data, error);
                                }
                            }];
}

///
/// Get parking lots
/// Gets a list of [ParkingLot] entities.
///  @param limit Limits the results to a specified number, defaults to 50 (optional, default to @50)
///
///  @param offset Offsets the results to a specified number, defaults to 0 (optional, default to @0)
///
///  @returns TGPaginatedParkingLotsList*
///
-(NSURLSessionTask*) getParkingLotsWithLimit: (NSNumber*) limit
    offset: (NSNumber*) offset
    completionHandler: (void (^)(TGPaginatedParkingLotsList* output, NSError* error)) handler {
    NSMutableString* resourcePath = [NSMutableString stringWithFormat:@"/parking_lots"];

    NSMutableDictionary *pathParams = [[NSMutableDictionary alloc] init];

    NSMutableDictionary* queryParams = [[NSMutableDictionary alloc] init];
    if (limit != nil) {
        queryParams[@"limit"] = limit;
    }
    if (offset != nil) {
        queryParams[@"offset"] = offset;
    }
    NSMutableDictionary* headerParams = [NSMutableDictionary dictionaryWithDictionary:self.apiClient.configuration.defaultHeaders];
    [headerParams addEntriesFromDictionary:self.defaultHeaders];
    // HTTP header `Accept`
    NSString *acceptHeader = [self.apiClient.sanitizer selectHeaderAccept:@[@"application/json"]];
    if(acceptHeader.length > 0) {
        headerParams[@"Accept"] = acceptHeader;
    }

    // response content type
    NSString *responseContentType = [[acceptHeader componentsSeparatedByString:@", "] firstObject] ?: @"";

    // request content type
    NSString *requestContentType = [self.apiClient.sanitizer selectHeaderContentType:@[]];

    // Authentication setting
    NSArray *authSettings = @[@"TractionGuestAuth"];

    id bodyParam = nil;
    NSMutableDictionary *formParams = [[NSMutableDictionary alloc] init];
    NSMutableDictionary *localVarFiles = [[NSMutableDictionary alloc] init];

    return [self.apiClient requestWithPath: resourcePath
                                    method: @"GET"
                                pathParams: pathParams
                               queryParams: queryParams
                                formParams: formParams
                                     files: localVarFiles
                                      body: bodyParam
                              headerParams: headerParams
                              authSettings: authSettings
                        requestContentType: requestContentType
                       responseContentType: responseContentType
                              responseType: @"TGPaginatedParkingLotsList*"
                           completionBlock: ^(id data, NSError *error) {
                                if(handler) {
                                    handler((TGPaginatedParkingLotsList*)data, error);
                                }
                            }];
}

///
/// Get stalls of parking lot
/// Gets a list of [ParkingStall] entities.
///  @param parkingLotId  
///
///  @param limit Limits the results to a specified number, defaults to 50 (optional, default to @50)
///
///  @param offset Offsets the results to a specified number, defaults to 0 (optional, default to @0)
///
///  @returns TGPaginatedParkingStallsList*
///
-(NSURLSessionTask*) getParkingStallsWithParkingLotId: (NSString*) parkingLotId
    limit: (NSNumber*) limit
    offset: (NSNumber*) offset
    completionHandler: (void (^)(TGPaginatedParkingStallsList* output, NSError* error)) handler {
    // verify the required parameter 'parkingLotId' is set
    if (parkingLotId == nil) {
        NSParameterAssert(parkingLotId);
        if(handler) {
            NSDictionary * userInfo = @{NSLocalizedDescriptionKey : [NSString stringWithFormat:NSLocalizedString(@"Missing required parameter '%@'", nil),@"parkingLotId"] };
            NSError* error = [NSError errorWithDomain:kTGParkingApiErrorDomain code:kTGParkingApiMissingParamErrorCode userInfo:userInfo];
            handler(nil, error);
        }
        return nil;
    }

    NSMutableString* resourcePath = [NSMutableString stringWithFormat:@"/parking_lots/{parking_lot_id}/parking_stalls"];

    NSMutableDictionary *pathParams = [[NSMutableDictionary alloc] init];
    if (parkingLotId != nil) {
        pathParams[@"parking_lot_id"] = parkingLotId;
    }

    NSMutableDictionary* queryParams = [[NSMutableDictionary alloc] init];
    if (limit != nil) {
        queryParams[@"limit"] = limit;
    }
    if (offset != nil) {
        queryParams[@"offset"] = offset;
    }
    NSMutableDictionary* headerParams = [NSMutableDictionary dictionaryWithDictionary:self.apiClient.configuration.defaultHeaders];
    [headerParams addEntriesFromDictionary:self.defaultHeaders];
    // HTTP header `Accept`
    NSString *acceptHeader = [self.apiClient.sanitizer selectHeaderAccept:@[@"application/json"]];
    if(acceptHeader.length > 0) {
        headerParams[@"Accept"] = acceptHeader;
    }

    // response content type
    NSString *responseContentType = [[acceptHeader componentsSeparatedByString:@", "] firstObject] ?: @"";

    // request content type
    NSString *requestContentType = [self.apiClient.sanitizer selectHeaderContentType:@[]];

    // Authentication setting
    NSArray *authSettings = @[@"TractionGuestAuth"];

    id bodyParam = nil;
    NSMutableDictionary *formParams = [[NSMutableDictionary alloc] init];
    NSMutableDictionary *localVarFiles = [[NSMutableDictionary alloc] init];

    return [self.apiClient requestWithPath: resourcePath
                                    method: @"GET"
                                pathParams: pathParams
                               queryParams: queryParams
                                formParams: formParams
                                     files: localVarFiles
                                      body: bodyParam
                              headerParams: headerParams
                              authSettings: authSettings
                        requestContentType: requestContentType
                       responseContentType: responseContentType
                              responseType: @"TGPaginatedParkingStallsList*"
                           completionBlock: ^(id data, NSError *error) {
                                if(handler) {
                                    handler((TGPaginatedParkingStallsList*)data, error);
                                }
                            }];
}



@end
