#ifndef RADAR_ALGO_CONFIG_INCLUDE
#define RADAR_ALGO_CONFIG_INCLUDE

#if defined(__cplusplus)
extern "C" {
#endif

/********************** 算法配置 **********************/
/* 使能聚类算法 */
#define CONFIG_DBSCAN_ENABLE

/* 使能跟踪算法 */
// #define CONFIG_TRACKER_ENABLE

/* 使能手势识别 */
#define CONFIG_GESTURE_ENABLE

/* 使能靠近亮屏 */
#define CONFIG_BRIGHTNESS_ENABLE

/* 是否打印算法方法耗时时间 */
// #define CONFIG_PRINT_ALGO_CAST
/******************************************************/

/******************** 雷达配置参数 ********************/
/* PI的定义 */
#if !defined(M_PI)
#define M_PI                                        (3.14159265358979323846f)
#endif

/* 点云最大数 */
#define CONFIG_OBJECT_MAX                           (8)

/* 雷达工作波长(m) */
#define CONFIG_RADAR_LAMDA                          (0.005f)

/* 帧时间间隔(s) */
#define CONFIG_RADAR_T_FRAME                        (0.05f)

/* 速度分辨率(m/s) */
#define CONFIG_RADAR_VEL_RES                        (CONFIG_RADAR_LAMDA / (2 * CONFIG_RADAR_T_FRAME))
/******************************************************/

/******************** CFAR配置参数 ********************/
/* CFAR幅度阈值 */
#define CONFIG_CFAR_TH_AMP                          (5.0f)
#define CONFIG_CFAR_TH_AMP_BRIGHT                   (3.0f)

/* CFAR阈值检测偏移量 */
#define CONFIG_CFAR_TH_OFFSET                       (50.0f)
#define CONFIG_CFAR_TH_OFFSET_BRIGHT                (30.0f)

/* CFAR底噪平均系数 */
#define CONFIG_CFAR_NCOEF                           (0.02f)

/* CFAR阶梯型衰减幅度 */
#define CONFIG_CFAR_LADDER_COEF                     (0.5f)

/* CFAR(LADDER版本)阈值检测阈值，低于噪声这么多倍的点不检测 */
#define CONFIG_CFAR_TH_OFFSET_LADDER                (50.0f)

/* 最终结果幅值过滤 */
#define CONFIG_DBF_MIN_TH_AMP                       (10.0f)

/* CFAR保护单元大小 - 速度维度 */
#define CONFIG_CFAR_NUM_GUARD_VEL                   (2)

/* CFAR保护单元大小 - 距离维度 */
#define CONFIG_CFAR_NUM_GUARD_RANGE                 (1)

/* CFAR训练单元大小 - 速度维度 */
#define CONFIG_CFAR_NUM_TRAIN_VEL                   (3)

/* CFAR训练单元大小 - 距离维度 */
#define CONFIG_CFAR_NUM_TRAIN_RANGE                 (2)

/* CFAR距离维度起始bin索引 */
#define CONFIG_CFAR_RBIN_START_IDX                  (1)

/* CFAR类型: 0:classiy; 1:cut; 2:ladder */
#define CFAR_CLASSIFY                               (0)
#define CFAR_CUT                                    (1)
#define CFAR_LADDER                                 (2)
/******************************************************/

/******************** 聚类配置参数 ********************/
/* DBSCAN基础聚类半径，单位：米 */
#define CONFIG_CLUSTER_EPS_M                        (0.4f)

/* DBSCAN最小邻居数(0-1.0m内，30°内) */
#define CONFIG_CLUSTER_MIN_SAMPLES1                 (4)

/* DBSCAN最小邻居数(1.0m外，30°内) */
#define CONFIG_CLUSTER_MIN_SAMPLES2                 (3)

/* DBSCAN最小邻居数(0-1.0m内，30°外) */
#define CONFIG_CLUSTER_MIN_SAMPLES3                 (3)

/* DBSCAN最小邻居数(1.0m外，30°外) */
#define CONFIG_CLUSTER_MIN_SAMPLES4                 (2)

/* SNR权重放大量 */
#define CONFIG_CLUSTER_SNR_BOOST_BETA               (0.35f)

/* 单点成簇的SNR阈值(dB) */
#define CONFIG_CLUSTER_SNR_SINGLETON_THRESHOLD_DB   (80.0f)

/* 聚类最小接受大小 */
#define CONFIG_CLUSTER_ACCEPT_MIN_SIZE              (1)
/******************************************************/

/******************** 靠近检测参数配置 ********************/
/* 最小SNR */
#define CONFIG_NEAR_MIN_SNR_DB                      (20.0f)

/* 靠近触发连续帧数(防抖) */
#define CONFIG_NEAR_TRIGGER_FRAME_COUNT             (5)

/* 离开判定连续帧数(防止闪屏) */
#define CONFIG_NEAR_RELEASE_FRAME_COUNT             (10)
/******************************************************/

#if defined(__cplusplus)
}
#endif

#endif
