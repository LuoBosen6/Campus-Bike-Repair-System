package com.zxtk.common.constant;

/**
 * 缓存的key 常量
 *
 * @author zxtk
 */
public class CacheConstants {

    public static final String PROJECT = "demo:";
    /**
     * 登录用户 redis key
     */
    public static final String LOGIN_TOKEN_KEY = PROJECT + "login_tokens:";

    /**
     * 验证码 redis key
     */
    public static final String CAPTCHA_CODE_KEY = PROJECT + "captcha_codes:";

    /**
     * 参数管理 cache key
     */
    public static final String SYS_CONFIG_KEY = PROJECT + "sys_config:";

    /**
     * 字典管理 cache key
     */
    public static final String SYS_DICT_KEY = PROJECT + "sys_dict:";

    /**
     * 防重提交 redis key
     */
    public static final String REPEAT_SUBMIT_KEY = PROJECT + "repeat_submit:";

    /**
     * 限流 redis key
     */
    public static final String RATE_LIMIT_KEY = PROJECT + "rate_limit:";

    /**
     * 登录账户密码错误次数 redis key
     */
    public static final String PWD_ERR_CNT_KEY = PROJECT + "pwd_err_cnt:";

    /**
     * @author liuyong
     * @version 1.0
     * @deprecation
     * @return
     * @exception 工作量排名
     * @date
     * @param
     */
    public static final String WORKCOUNT_RANK_PREFIX = PROJECT + "work_count:";

    /**
     * @author liuyong
     * @version 1.0
     * @deprecation
     * @return
     * @exception 信息量排名
     * @date
     * @param
     */
    public static final String INFOCOUNT_RANK_PREFIX = PROJECT + "info_count:";

    /**
     * @author liuyong
     * @version 1.0
     * @deprecation
     * @return
     * @exception 有效打卡数排名
     * @date
     * @param
     */
    public static final String CLOCK_RANK_PREFIX = PROJECT + "clock_count:";

    /**
     * @author liuyong
     * @version 1.0
     * @deprecation
     * @return
     * @exception 拜访机构数排名
     * @date
     * @param
     */
    public static final String AGENT_RANK_PREFIX = PROJECT + "agent_count:";

    /**
     * @author liuyong
     * @version 1.0
     * @deprecation
     * @return
     * @exception 基础信息采集
     * @date
     * @param
     */
    public static final String BASE_RANK_PREFIX = PROJECT + "base_count:";

    /**
     * @author liuyong
     * @version 1.0
     * @deprecation
     * @return
     * @exception 详细信息采集
     * @date
     * @param
     */
    public static final String DETAIL_RANK_PREFIX = PROJECT + "detail_count:";

    /**
     * @author liuyong
     * @version 1.0
     * @deprecation
     * @return
     * @exception 日榜
     * @date
     * @param
     */
    public static final String DAILY_RANK_PREFIX =  "daily_rank:";

    /**
     * @author liuyong
     * @version 1.0
     * @deprecation
     * @return
     * @exception 周榜
     * @date
     * @param
     */
    public static final String WEEKLY_RANK_PREFIX =   "weekly_rank:";

    /**
     * @author liuyong
     * @version 1.0
     * @deprecation
     * @return
     * @exception 月榜
     * @date
     * @param
     */
    public static final String MONTHLY_RANK_PREFIX =  "monthly_rank:";


}
