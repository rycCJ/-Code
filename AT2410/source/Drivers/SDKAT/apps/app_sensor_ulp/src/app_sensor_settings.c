#include "app_sensor_settings.h"
#include "target_config.h"

#define MAX_SEN_LEVEL        10

static sensor_radar_setting_t  m_sensor_det_cfg = {
	 .delta_sta  =  PARA_MOT_STA_DIST_CM,
	 .sensitivity = PARA_MOT_SENS_LEVEL,
	 .delta_sto   = PARA_MOT_STO_DIST_CM,
#ifdef CFG_MICRO_DET
	. micro_delta_sta   = PARA_MICRO_MOT_STA_DIST_CM,
	. micro_sensitivity = PARA_MICRO_SENS_LEVEL,
	. micro_delta_sto   = PARA_MICRO_MOT_STO_DIST_CM,
#endif
#ifdef CFG_PRESENCE_DET
	. bhr_delta_sta   = PARA_BHR_STA_DIST_CM,
	. bhr_sensitivity = PARA_BHR_SENS_LEVEL,
	. bhr_delta_sto   = PARA_BHR_STO_DIST_CM,
#endif
};

void* app_sensor_ulp_setting_get()
{
	return (void*)&m_sensor_det_cfg;
}
void app_sensor_ulp_mdet_delta_set(u16 value)
{
	m_sensor_det_cfg.delta_sto = value;
}

u16 app_sensor_ulp_mdet_undelta_get(void)
{
	return m_sensor_det_cfg.delta_sta;
}

void app_sensor_ulp_mdet_undelta_set(u16 value)
{
	 m_sensor_det_cfg.delta_sta = value;
}

u16 app_sensor_ulp_mdet_delta_get(void)
{
	return m_sensor_det_cfg.delta_sto;
}

void app_sensor_ulp_mdet_sen_lev_set(u8 lev)
{
	u8 sen_lev  = (lev < MAX_SEN_LEVEL) ? lev : MAX_SEN_LEVEL;

	m_sensor_det_cfg.sensitivity = sen_lev;
}

u8 app_sensor_ulp_mdet_sen_lev_get(void)
{
	return  m_sensor_det_cfg.sensitivity;
}
#ifdef CFG_MICRO_DET

void app_sensor_ulp_micro_mdet_delta_set(u16 value)
{
	m_sensor_det_cfg.micro_delta_sto = value;
}

u16 app_sensor_ulp_micro_mdet_delta_get(void)
{
	return m_sensor_det_cfg.micro_delta_sto;
}

u16 app_sensor_ulp_micro_mdet_undelta_get(void)
{
	return m_sensor_det_cfg.micro_delta_sta;
}

void app_sensor_ulp_micro_mdet_undelta_set(u16 value)
{
	 m_sensor_det_cfg.micro_delta_sta = value;
}

void app_sensor_ulp_micro_mdet_sen_lev_set(u8 lev)
{
	u8 sen_lev  = (lev < MAX_SEN_LEVEL) ? lev : MAX_SEN_LEVEL;

	m_sensor_det_cfg.micro_sensitivity = sen_lev;
}

u8 app_sensor_ulp_micro_mdet_sen_lev_get(void)
{
	return  m_sensor_det_cfg.micro_sensitivity;
}
#endif
