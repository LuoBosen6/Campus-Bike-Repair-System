package com.zxtk.common.utils;


/**
 * 雪花ID工具类
 */
public class SnowflakeIdUtil {

    /**
     * 起始时间戳 2025‑01‑01 00:00:00
     */
    private static final long START_TIMESTAMP = 1735689600000L;

    /**
     * 机器ID所占位数
     */
    private static final long WORKER_ID_BITS = 5L;
    /**
     * 数据中心ID所占位数
     */
    private static final long DATA_CENTER_ID_BITS = 5L;
    /**
     * 序列号所占位数
     */
    private static final long SEQUENCE_BITS = 12L;

    /**
     * 机器ID最大值 31
     */
    private static final long MAX_WORKER_ID = (1L << WORKER_ID_BITS) - 1;
    /**
     * 数据中心ID最大值 31
     */
    private static final long MAX_DATA_CENTER_ID = (1L << DATA_CENTER_ID_BITS) - 1;

    /**
     * 机器ID左移位数
     */
    private static final long WORKER_ID_SHIFT = SEQUENCE_BITS;
    /**
     * 数据中心ID左移位数
     */
    private static final long DATA_CENTER_ID_SHIFT = SEQUENCE_BITS + WORKER_ID_BITS;
    /**
     * 时间戳左移位数
     */
    private static final long TIMESTAMP_SHIFT = SEQUENCE_BITS + WORKER_ID_BITS + DATA_CENTER_ID_BITS;

    /**
     * 序列号掩码，最大4095
     */
    private static final long SEQUENCE_MASK = (1L << SEQUENCE_BITS) - 1;


    private final long workerId;
    private final long dataCenterId;
    private long sequence = 0L;
    private long lastTimestamp = -1L;


    /**
     * @param workerId     机器ID 0~31
     * @param dataCenterId 数据中心ID 0~31
     */
    public SnowflakeIdUtil(long workerId, long dataCenterId) {
        if (workerId > MAX_WORKER_ID || workerId < 0) {
            throw new IllegalArgumentException("workerId超出范围(0~31)");
        }
        if (dataCenterId > MAX_DATA_CENTER_ID || dataCenterId < 0) {
            throw new IllegalArgumentException("dataCenterId超出范围(0~31)");
        }
        this.workerId = workerId;
        this.dataCenterId = dataCenterId;
    }

    /**
     * 获取下一个雪花ID
     * @return 雪花ID long
     */
    public synchronized long nextId() {
        long currentTimestamp = System.currentTimeMillis();

        // 时钟回拨，直接抛异常
        if (currentTimestamp < lastTimestamp) {
            throw new RuntimeException("时钟回拨，拒绝生成雪花ID");
        }

        //同一毫秒内，序列号自增
        if (currentTimestamp == lastTimestamp) {
            sequence = (sequence + 1) & SEQUENCE_MASK;
            //本毫秒序列号耗尽，等待下一毫秒
            if (sequence == 0) {
                currentTimestamp = waitNextMillis(lastTimestamp);
            }
        } else {
            sequence = 0L;
        }

        lastTimestamp = currentTimestamp;

        return ((currentTimestamp - START_TIMESTAMP) << TIMESTAMP_SHIFT)
                | (dataCenterId << DATA_CENTER_ID_SHIFT)
                | (workerId << WORKER_ID_SHIFT)
                | sequence;
    }

    /**
     * 阻塞等到下一毫秒
     */
    private long waitNextMillis(long lastTs) {
        long ts = System.currentTimeMillis();
        while (ts <= lastTs) {
            ts = System.currentTimeMillis();
        }
        return ts;
    }


    // ========= 单机直接用静态实例 =========
    private static final SnowflakeIdUtil INSTANCE = new SnowflakeIdUtil(0, 0);

    public static long genId() {
        return INSTANCE.nextId();
    }
}