#ifndef __APP_SENSOR_SETTINGS__
#define __APP_SENSOR_SETTINGS__

#include "at_types.h"

typedef struct {
	u16 delta_sta;
	u16 sensitivity;
	u32 delta_sto;
#ifdef CFG_MICRO_DET
	u16 micro_delta_sta;
	u16 micro_sensitivity;
	u32 micro_delta_sto;
#endif
#ifdef CFG_PRESENCE_DET
	u16 bhr_delta_sta;
	u16 bhr_sensitivity;
	u32 bhr_delta_sto;
#endif
} sensor_radar_setting_t;
void* app_sensor_ulp_setting_get();
void app_sensor_ulp_mdet_delta_set(u16 value);
void app_sensor_ulp_mdet_sen_lev_set(u8 lev);
u8 app_sensor_ulp_mdet_sen_lev_get(void);
u16 app_sensor_ulp_mdet_delta_get(void);
void app_sensor_ulp_mdet_undelta_set(u16 value);
u16 app_sensor_ulp_mdet_undelta_get(void);
void app_sensor_ulp_micro_mdet_delta_set(u16 value);
u16 app_sensor_ulp_micro_mdet_delta_get(void);
u16 app_sensor_ulp_micro_mdet_undelta_get(void);
void app_sensor_ulp_micro_mdet_undelta_set(u16 value);
void app_sensor_ulp_micro_mdet_sen_lev_set(u8 lev);
u8 app_sensor_ulp_micro_mdet_sen_lev_get(void);

#endif

