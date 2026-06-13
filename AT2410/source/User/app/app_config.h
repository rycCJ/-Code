#ifndef APP_CONFIG_INCLUDE
#define APP_CONFIG_INCLUDE

#if defined(__cplusplus)
extern "C" {
#endif

/************************** 应用业务案例选项 **************************/
/* 手势识别案例 */
#define APP_CASE_GESTURE

/* 打印聚类信息 */
// #define CONFIG_PRINT_DBSCAN

/* 打印点云信息 */
#define CONFIG_PRINT_CLUSTER

/* 打印跟踪信息 */
// #define CONFIG_PRINT_TRACKER
/**********************************************************************/

/**************************** 输出串口协议 ****************************/
#define CONFIG_USART_PROTO_INFOHAND
/**********************************************************************/

#if defined(__cplusplus)
}
#endif

#endif
