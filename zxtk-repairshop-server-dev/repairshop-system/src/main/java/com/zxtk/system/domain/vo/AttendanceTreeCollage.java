package com.zxtk.system.domain.vo;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.util.ArrayList;
import java.util.List;

@Data
public class AttendanceTreeCollage {
    @Schema(name = "院校Id",description = "院校Id")
    private String collegeId;
    @Schema(name = "院校名称",description = "院校名称")
    private String collegeName;
    List<AttendanceTreeCollageUser> users = new ArrayList<>();
}
