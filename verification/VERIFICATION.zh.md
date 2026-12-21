# 早期长证明的核验记录

**核验范围。** 早期的 Lean 长证明于 2026 年 12 月 20 日完成本地复编。核验涉及有向点对的全族估计、普通梯度、弱运动及给定误差的三项推论，以及端点势的可定义性。下表列出追踪这些结论时所用的 25 个主要入口，含两项构造输入资料的定义。各入口与原公开命题目录没有逐项对应关系。这里没有声称已经证明整份目录。

## 普通梯度结论与原公开目录

命题文件按 GradientDynamics 的 `50472bd256176b8fb6675b81cccb9771a618931e` 版本对照。`Basic` 和 `Hits` 给出所用的 o-极小结构、坐标、非空实开区间上的经典负梯度解及由至多给定个数的序连通集合覆盖的定义。空区间和单点均允许。

* **全族结论 S02 是明列的合取项。** 冻结模块 `Target.lean` 的内容恰为该版 `GradientDynamics/S02.lean` 删去一行未证定理，保留了 `PotentialFamily` 及 `Statement` 的原定义。`RelNoiseWeakFrontierCore.lean` 中 `WeakRawRelNoiseMultiChartAllFourFrontier.GradAllFiveConclusions` 的第一项就是 `GradientDynamics.S02.Statement`。取 `ShortProof.Ordinary.all_five.1` 得此命题。证明没有使用命题目录中的占位证明。固定联合可定义的两族后，先选分量数上界，再任取势参数、测试参数、区间和解。势只需对空间变量连续可微。测试参数可以带有势参数的一份副本。
* **逐轨结论 S01 可特化得到。** 固定势和测试集。两个参数空间都取零维，以唯一一点为参数，把域、函数图和测试集沿坐标同构拉回。全族假设便化为给定的开域、可定义性与空间正则性。S02 给出 S01 对该测试所需的有限区间覆盖。这里给出的是数学推导。下表没有另列名为 `GradientDynamics.S01.statement` 的 Lean 证明。
* 对全族命中指示共同有效的势见 `ShortProof.Ordinary.indicators`，它在选解之前确定。五项联合结论中逐轨存在的有界势本身尚不足以给出这一次序。原目录只用开区间。将端点也计入的表述还须用论文中的端点论证。只计分量数时，至多补入两个单点。

## 已经做过的检查

运行环境为 Apple 芯片上的 Lean 4.36.0，编译器版本号为 `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`。本地 Mathlib 与原目录的依赖清单指向同一版本 `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`。两个项目库各从空输出目录开始。先编截断变差库的 14 份源，再由主库的 3,102 份源导入。合计 177,845 行，包含核验、回归和扩展。此次复用了编译器配套库、Mathlib、两份基础模块和先前项目的 545 个已编模块。此前 545 份项目源共 462,829 行，运行首尾均核对了源文件和编译结果的摘要。

共复查 9,164 份传递公理报告，涉及 9,159 个不同的声明，只允许 `propext`、`Classical.choice`、`Quot.sound`。报告覆盖下列 25 个主要入口及另 7 个扩展或兼容入口。单计这 25 个主要入口，递归导入了 3,258 个项目模块和两份基础模块，未含编译器配套库和通用库。沿类型和证明体追踪，项目模块内按模块与声明名共同去重有 16,181 项。各计数的对象不同，不能相加。

**复现界限。** 这里记录作者一侧的复编。随附校验和覆盖本摘要和清单。仅凭这些记录还不能复现 Lean 编译，需要对应的源文件、依赖版本、构建次序和工具链。复用已编依赖时，仍须另核依赖对象的来源。上述本地核验没有逐项认证形式化定义与原数学问题的对应，也没有认证修改后论文中的所有推导。特别是采样与区间细分的改写，仍需单独复核。两条改写路线及各自的核验情况都不在这份记录之内。

## 如何查表

源码位置按早期长证明标注。每行简述一项声明的用途，以 Lean 的完整声明和所列假设为准。网的共尾结论都保留原有的权重非负、许可匹配、剩余量及各项检验条件。最优匹配结论以两项估计作为输入。[入口清单](roots.tsv) 列出各项所属的全部组、完整名称、文件摘要和公理。[数值记录](summary.json) 给出统计口径。

| 序号 | 类别 | Lean 声明 | 模块与行号 | 用途 |
|---:|---|---|---|---|
| 1 | theorem | `ShortProof.Mixed.Formula.uniform_transfer` | `UniformTransfer.lean:39` | 对每个可用费用及所有充分高阶，统一给出点对与运动估计、严格余量下的实现和预留一阶。 |
| 2 | theorem | `ShortProof.Mixed.Formula.joint_minimum` | `UniformEndpoint.lean:25` | 已给同一组点对和实段估计，由端点选出的最优许可匹配适用于随后所有同端点运动。 |
| 3 | theorem | `ShortProof.Mixed.Formula.Course.closed_price` | `ClosedLabels.lean:32` | 闭段费用等于输入标签变差与分割费用之和。 |
| 4 | theorem | `ShortProof.Mixed.Formula.Course.closed_variation` | `ClosedLabels.lean:26` | 对可用费用读回闭段输出变差。 |
| 5 | theorem | `ShortProof.Mixed.Formula.Course.previous_value` | `CourseStatement.lean:28` | 删去最高输入一阶保持每个时刻的可见记录。 |
| 6 | theorem | `ShortProof.Mixed.Formula.cofinal_pairs` | `RecordMotion.lean:38` | 在端点可比、未配权消失且接点和点表通过共尾检验时，加权点对输出趋零。 |
| 7 | theorem | `ShortProof.Mixed.Formula.cofinal_samples` | `OriginalSamples.lean:25` | 接点和路径通过共尾检验时，指定观测及样本窗口的加权和趋零。 |
| 8 | theorem | `ShortProof.Mixed.Formula.cofinal_variations` | `OriginalSamples.lean:38` | 在相应路径和接点检验下，加权总输出变差趋零。 |
| 9 | theorem | `ShortProof.Ordinary.all_five` | `OrdinaryFive.lean:14` | 五项联合结论涵盖 S02、空间相交、逐轨有共同界的势及两项采样估计。 |
| 10 | theorem | `ShortProof.Ordinary.descent_all` | `OrdinaryComplete.lean:17` | 对给定族和可用费用，经典流共用同结构可定义的端点势及其下降估计。 |
| 11 | theorem | `ShortProof.Ordinary.indicators` | `OrdinaryComplete.lean:29` | 先选共同有界可定义势，控制全族命中指示的变化。 |
| 12 | theorem | `ShortProof.Mixed.Formula.visible_all` | `VisibleAll.lean:26` | 可见观测、全族资料、相邻阶及针对给定请求的估计。 |
| 13 | theorem | `ShortProof.Mixed.on_domains` | `ScopeFull.lean:22` | 按原定义域作选择，保持直接点表价及输入次序。 |
| 14 | theorem | `ShortProof.Mixed.with_observations` | `JointFull.lean:23` | 对附加观测及信号测试，在相邻阶联合预选。 |
| 15 | def | `ShortProof.Mixed.Source.original_weak` | `InitialWeak.lean:25` | 由指定的连续性、零测像、速度、读回和余差检验构造弱轨道。 |
| 16 | theorem | `ShortProof.Mixed.Ground.Rows.original_data` | `GradedEntry.lean:32` | 核对原坐标编码下的输入、顺序和两种点表。 |
| 17 | def | `ShortProof.Mixed.Source.original_segment` | `InitialSegment.lean:23` | 由给定的可微弧覆盖、读回及实际余差检验构造覆盖轨道。 |
| 18 | theorem | `ShortProof.Mixed.original_signals` | `PhysicalSignals.lean:25` | 原给定信号、可用检验、可定义势及逐段和加权估计。 |
| 19 | theorem | `ShortProof.Mixed.Selection.Report.budget_integral` | `ReportIntegral.lean:25` | 在功及误差满足所列可测性时，识别报告费用的积分式。 |
| 20 | theorem | `ShortProof.Mixed.Selection.graph_transfer` | `ReportTransfer.lean:21` | 报告有限费时的逐段正则性恢复和变差估计，以及批量加权估计。 |
| 21 | theorem | `ShortProof.Mixed.Selection.graph_convergence` | `ReportLimits.lean:21` | 充分高固定阶的接点、分割、功与误差检验给出总量和样本和收敛。 |
| 22 | theorem | `ShortProof.Mixed.Selection.cofinal_raw` | `RawCofinal.lean:39` | 共尾输入前缀的实际误差检验使加权总量趋零。 |
| 23 | theorem | `ShortProof.Mixed.Selection.cofinal_raw_samples` | `RawNetSamples.lean:29` | 对任意许可样本给出相应收敛。 |
| 24 | theorem | `ShortProof.Mixed.Selection.cofinal_reports` | `RawReportCofinal.lean:31` | 对共尾报告资料同时得到总量和样本收敛。 |
| 25 | theorem | `ShortProof.Mixed.Formula.Choice.global_reading` | `WholeReading.lean:27` | 所选势在给定结构和坐标中的全域可定义性。 |
