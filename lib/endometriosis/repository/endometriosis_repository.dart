import 'package:endometriosis_lib_flutter/common/extension/string_extension.dart';
import 'package:flutter_rapid/flutter_rapid.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import '../../common/method/utils.dart';
import '../../config/api_config.dart';
import '../dto/content.dart';
import '../dto/data.dart';
import '../dto/result_dto.dart';
import '../dto/screening_page.dart';
import '../enum/bleedding_enum.dart';
import '../enum/content_enum.dart';
import '../enum/menstrual_cycle_enum.dart';
import '../enum/pain_rating_enum.dart';
import '../enum/pattern of pain_enum.dart';
import '../enum/period_last_days_enum.dart';
import '../enum/relationship_enum.dart';
import '../enum/yes_no_divorced_enum.dart';
import '../enum/yes_no_dontknow_enum.dart';
import '../enum/yes_no_enum.dart';
import '../enum/yes_no_often_enum.dart';


class EndometriosisRepository extends HttpProvider {

  List<ScreeningPage> getScreeningPages({
    int? birthDate,
    List<Input?>? inputs,
    bool isDetailsView = false,
    int? heightInFeet,
    double? heightInInchi,
    double? weightInKg,
  }) {
    return [
      ScreeningPage(
          page: 1,
          contents: [
            Content(
              key: 'pm1',
              initialValue: isDetailsView? DateTime.fromMillisecondsSinceEpoch(int.parse(inputs?.firstWhereOrNull((item)=>item?.questionCode == 'pm1')?.answerText?.first??"")) : DateTime.fromMillisecondsSinceEpoch(birthDate??DateTime.now().millisecondsSinceEpoch),
              readOnly: isDetailsView,
              ignore: birthDate != null,
              label: 'What is your date of birth?',
              hint: 'Age',
              type: ContentEnum.AGE_DATE_OF_BIRTH,
              valueTransformer: AgeValueTrandformer,
              children: [
                Content(
                  label: 'Write down your Height & Weight',
                  type: ContentEnum.BMI,
                  children : [
                    Content(
                        key: 'BMI',
                        type: ContentEnum.HIDDEN,
                        initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'BMI')?.answerValue??"0": "0",
                        valueTransformer: (value)=> 0,
                    ),
                    Content(
                      key: 'BMI_hf_child',
                      hint: 'Height(feet)',
                      type: ContentEnum.BMI,
                      required: true,
                      initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'BMI')?.answerText![0]: heightInFeet?.toString(),
                      validators: [
                        FormBuilderValidators.min(0, errorText: 'Min 0'.tr),
                        FormBuilderValidators.max(7, errorText: 'Max 7'.tr)
                      ],
                    ),
                    Content(
                      key: 'BMI_hi_child',
                      hint: 'Height(inch)',
                      required: true,
                      initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'BMI')?.answerText![1]: heightInInchi?.toString(),
                      validators: [
                        FormBuilderValidators.transform(<String>(value)=> value == null || value.toString().isEmpty ? "0" : value, FormBuilderValidators.min(0, errorText: 'Min 0'.tr)),
                        FormBuilderValidators.transform(<String>(value)=> value == null || value.toString().isEmpty ? "0" : value, FormBuilderValidators.max(11.99, errorText: 'Max 11.99'.tr)),
                      ],
                    ),
                    Content(
                      key: 'BMI_w_child',
                      hint: 'Weight(kg)',
                      initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'BMI')?.answerText![2]: weightInKg?.toString(),
                      validators: [
                        FormBuilderValidators.min(0, errorText: 'Min 0'.tr),
                        FormBuilderValidators.max(160, errorText: 'Max 160'.tr)
                      ],
                    ),
                  ],
                ),
                Content(
                    key: 'pm2',
                    label: 'At what age did you have your first period?',
                    hint: 'Age',
                    initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'pm2')?.answerText?.first: null,
                    readOnly: isDetailsView,
                    type: ContentEnum.AGE_FIRST_PERIOD,
                    options: [],
                    valueTransformer:(value)=> (int.tryParse(value)??0) >11? 0: 1
                ),
                Content(
                  key: 'pmi1',
                  label: 'Are you married?',
                  type: ContentEnum.ARE_YOU_MARRIED,
                  options: YesNoDivorcedEnum.getDataList(),
                  initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'pmi1')?.answerText?.first: null,
                  readOnly: isDetailsView,
                  valueTransformer: (value)=> 0,
                  children: [
                    Content(
                        key: 'pmi1_1',
                        label: 'At what age did you get married?',
                        hint: 'Age',
                        type: ContentEnum.DROPDOWN,
                        options: [],
                        initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'pmi1_1')?.answerText?.first: null,
                        readOnly: isDetailsView,
                        valueTransformer:(value)=> (int.tryParse(value)??0) >27? 1: 0
                    ),
                    Content(
                        key: 'pm3',
                        label: 'Do you have any children?',
                        type: ContentEnum.RADIO_GROUP,
                        options: YesNoEnum.getDataList(),
                        initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'pm3')?.answerText?.first??null: null,
                        readOnly: isDetailsView,
                        valueTransformer:(value)=> 0,
                        children: [
                          Content(
                              key: 'pm3_1',
                              label: 'How many children have you had so far?',
                              hint: 'label_select'.tr,
                              type: ContentEnum.DROPDOWN,
                              initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'pm3_1')?.answerText?.first: null,
                              readOnly: isDetailsView,
                              options: [...List.generate(2, (i) => Data(labelEn: "${(i+1).toString().trDigit()} ${'Child'.tr}", value: i+1),),Data(labelEn: '3 or More than 3 Children', value: 3)],
                              valueTransformer:(value)=> 0
                          )
                        ]
                    )
                  ],
                ),
              ]
            ),
          ]
      ),
      ScreeningPage(
          page: 2,
          contents: [
            Content(
              key: 'pd1',
              label: isDetailsView? 'Do you have a history of early pregnancy loss (Miscarriage, Ectopic pregnancy, Termination of pregnancy)': 'Do you have a history of early pregnancy loss due to any of the following causes?',
              description: 'Miscarriage: Spontaneous pregnancy loss occurring before 24 weeks of gestation.\n\nEctopic pregnancy: A pregnancy that occurs outside the uterine cavity.\n\nTermination of pregnancy:  Occurs before 24 weeks, either medically or surgically.',
              type: ContentEnum.PREGNANCY_LOSS,
              options: YesNoEnum.getDataList(),
              initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'pd1')?.answerText?.first: null,
              readOnly: isDetailsView,
              figures: [
                Data(value: "abortion.png", labelEn: 'Miscarriage'),
                Data(value: "ectopic_pregnancy.png", labelEn: 'Ectopic pregnancy'),
              ],
              figuresColumn: 2,
              figure: Data(value: "termination_of_pregnancy.png", labelEn: 'Termination of pregnancy'),
              children:[Content(
                  key: 'pmi2',
                  label: 'At what age did you first conceive?',
                  hint: 'Age',
                  type: ContentEnum.DROPDOWN,
                  initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'pmi2')?.answerText?.first: null,
                  readOnly: isDetailsView,
                  valueTransformer:(value)=> (int.tryParse(value)??0) >=30? 1: 0
              )],
            ),
          ]
      ),
      ScreeningPage(
          page: 3,
          contents: [
            Content(
              type: ContentEnum.IMAGE,
              isVisible: !isDetailsView,
              options: [Data(value: "history_of_infertility.png")],
            ),
            Content(
                key: 'pm4',
                label: 'Do you have / had a history of infertility or difficulties in conceiving?',
                type: ContentEnum.HISTORY_OF_INFERTILITY,
                initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'pm4')?.answerText?.first: null,
                readOnly: isDetailsView,
                options: YesNoEnum.getDataList()
            ),
          ]
      ),
      ScreeningPage(
          page: 4,
          contents: [
            Content(
              type: ContentEnum.IMAGE,
              isVisible: !isDetailsView,
              options: [Data(value: "treatment_for_infertility.png")],
            ),
            Content(
              key: 'pm5',
              label: 'Have you ever sought treatment for infertility or difficulties in conceiving?',
              type: ContentEnum.TREATMENT_FOR_INFERTILITY,
              initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'pm5')?.answerText?.first: null,
              readOnly: isDetailsView,
              options: YesNoEnum.getDataList(),
              children: [
                Content(
                  key: 'pm5_1_year_child',
                  initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'pm5_1')?.answerText![0]??"0": "0",
                  label: 'How long have you sought treatment for infertility or difficulties in conceiving?',
                  hint: 'Year',
                  type: ContentEnum.YEAR_MONTH_DAY,
                  validators: [
                    FormBuilderValidators.transform(<String>(value)=> value == null || value.toString().isEmpty ? "0" : value, FormBuilderValidators.min(0, errorText: 'Min 0'.tr)),
                  ],
                ),
                Content(
                  key: 'pm5_1_month_child',
                  initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'pm5_1')?.answerText![1]??"0": "0",
                  hint: 'Month',
                  validators: [
                    FormBuilderValidators.transform(<String>(value)=> value == null || value.toString().isEmpty ? "0" : value, FormBuilderValidators.min(0, errorText: 'Min 0'.tr)),
                    FormBuilderValidators.transform(<String>(value)=> value == null || value.toString().isEmpty ? "0" : value, FormBuilderValidators.max(11, errorText: 'Max 11'.tr)),
                  ],
                ),
                Content(
                  key: 'pm5_1_day_child',
                  initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'pm5_1')?.answerText![2]??"0": "0",
                  hint: 'Day',
                  validators: [
                    FormBuilderValidators.transform(<String>(value)=> value == null || value.toString().isEmpty ? "0" : value, FormBuilderValidators.min(0, errorText: 'Min 0'.tr)),
                    FormBuilderValidators.transform(<String>(value)=> value == null || value.toString().isEmpty ? "0" : value, FormBuilderValidators.max(30, errorText: 'Max 30'.tr)),
                  ],
                ),
                Content(
                    key: 'pm5_1',
                    initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'pm5_1')?.answerValue??"0": "0",
                    type: ContentEnum.HIDDEN,
                    valueTransformer:(value)=> 0
                ),
              ],
            ),
          ]
      ),
      ScreeningPage(
          page: 5,
          contents: [
            Content(
              key: 'pmi3',
              label: 'Have you been using any of the following contraceptive method?',
              initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'pmi3')?.answerText: null,
              readOnly: isDetailsView,
              type: ContentEnum.USING_CONTRACEPTIVE_METHOD,
              options: YesNoEnum.getDataList(),
              figures: [
                Data(value: "condom.png", labelEn: 'Condom'),
                Data(value: "oral_contraceptives.png", labelEn: 'Oral Contraceptives'),
                Data(value: "intra_uterine_contraceptive_device.png", labelEn: 'Intra Uterine Contraceptive device'),
                Data(value: "calendar_rhythm_method.png", labelEn: 'Calendar Rhythm method'),
                Data(value: "contraceptive_implant.png", labelEn: 'Contraceptive Implant'),
                Data(value: "tubectomy_tubal_ligation.png", labelEn: 'Tubectomy or tubal ligation'),
                Data(value: "injectable_contraceptives.png", labelEn: 'Injectable Contraceptives'),
              ],
              figuresColumn: 3,
              children: [
                Content(
                  key: 'pmi3_child',
                  type: ContentEnum.CHECKBOX_GROUP,
                  initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'pmi3')?.answerText: null,
                  readOnly: isDetailsView,
                  options: [
                    Data(value: 1, labelEn: 'Condom'),
                    Data(value: 2, labelEn: 'Oral Contraceptives'),
                    Data(value: 3, labelEn: 'Intra Uterine Contraceptive device'),
                    Data(value: 4, labelEn: 'Calendar Rhythm method'),
                    Data(value: 5, labelEn: 'Contraceptive Implant'),
                    Data(value: 6, labelEn: 'Tubectomy or tubal ligation'),
                    Data(value: 7, labelEn: 'Injectable Contraceptives')
                  ],
                ),
              ]
            ),
          ]
      ),
      ScreeningPage(
          page: 6,
          contents: [
            Content(
              key: 'rm1',
              label: 'Has anyone in your family (blood related relatives) suffered from endometriosis? (severe lower abdominal pain during menstruation)',
              type: ContentEnum.ENDOMETRIOSIS_IN_FAMILY,
              options: YesNoDontknowEnum.getDataList(),
              valueTransformer: (value)=> value==2?0:value,
              initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'rm1')?.answerText: null,
              readOnly: isDetailsView,
              children: [
                Content(
                  key: 'rm1_child',
                  initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'rm1')?.answerText: null,
                  readOnly: isDetailsView,
                  type: ContentEnum.CHECKBOX_GROUP,
                  options: RelationshipEnum.getDataList(),
                ),
              ]
            ),
          ]
      ),
      ScreeningPage(
          page: 7,
          contents: [
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.IMAGE,
              options: [Data(value: "interval_between_menstrual_cycles.png")],
            ),
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.PAGE_INDICATOR,
              initialValue: 1,
            ),
            Content(
              key: 'rm2',
              label: 'What is the usual interval between your menstrual cycles?',
              type: ContentEnum.RADIO_GROUP,
              initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'rm2')?.answerText?.first: null,
              readOnly: isDetailsView,
              options: MenstrualCycleEnum.getDataList(),
              valueTransformer: (value)=> value==1?1:
                                          value==2?0:
                                          value==3?0:value
            ),
            Content(
              key: 'rm3',
              label: 'How many days does your period usually last?',
              initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'rm3')?.answerText?.first: null,
              readOnly: isDetailsView,
              type: ContentEnum.RADIO_GROUP,
              options: PeriodLastDaysEnum.getDataList(),
            ),
          ]
      ),
      ScreeningPage(
          page: 8,
          contents: [
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.IMAGE,
              options: [Data(value: "bleeding_experience_during_menstruation.png")],
            ),
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.PAGE_INDICATOR,
              initialValue: 2,
            ),
            Content(
              key: 'rm4',
              label: 'Which type of bleeding do you usually experience during your menstruation?',
              description: 'Excessive or heavy bleeding refers to the need to change a fully soaked pad 8 to 10 times or more within 24 hours or a single day during menstruation.',
              type: ContentEnum.RADIO_GROUP,
              options: BleedingEnum.getDataList(),
              initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'rm4')?.answerText?.first: null,
              readOnly: isDetailsView,
              valueTransformer: (value)=> value==1?0:
                                          value==2?0:
                                          value==3?1:value
            ),
            Content(
              key: 'rm5',
              label: 'Do you usually pass clotted blood during menstruation?',
              type: ContentEnum.RADIO_GROUP,
              initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'rm5')?.answerText?.first: null,
              readOnly: isDetailsView,
              options: YesNoEnum.getDataList(),
            ),
          ]
      ),
      ScreeningPage(
          page: 9,
          contents: [
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.IMAGE,
              options: [Data(value: "small_amount_of_vaginal_bleeding.png")],
            ),
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.PAGE_INDICATOR,
              initialValue: 3,
            ),
            Content(
              key: 'rm6',
              label: "Did you experience a small amount of vaginal bleeding (just a few drops of blood) during the first ten days after birth? (If you don't know, you can ask your mother)",
              description: "A newborn female infant may experience slight vaginal bleeding any time between the first 2 to 10 days after birth. This is a natural phenomenon known as false menstruation.' It occurs when the mother's estrogen hormone levels suddenly drop after birth. The pink or blood-colored discharge should not remain more than 3 to 4 days.",
              type: ContentEnum.RADIO_GROUP,
              initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'rm6')?.answerText?.first: null,
              readOnly: isDetailsView,
              options: YesNoDontknowEnum.getDataList(),
              valueTransformer: (value)=>value==2?0:value
            ),
          ]
      ),
      ScreeningPage(
          page: 10,
          contents: [
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.IMAGE,
              options: [Data(value: "have_ovarian_cyst.png")],
            ),
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.PAGE_INDICATOR,
              initialValue: 4,
            ),
            Content(
              key: 'rd1',
              label: "Do you know if you have ovarian cyst?",
              description: "An ovarian cyst is a type of sac that usually filled with fluid. These cysts may develop within or on the surface of the ovary. Women have one ovary on each side of the uterus. Many people mistakenly think that ovarian cysts are ovarian tumors.",
              type: ContentEnum.RADIO_GROUP,
              initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'rd1')?.answerText?.first: null,
              readOnly: isDetailsView,
              options: YesNoDontknowEnum.getDataList(),
              valueTransformer: (value)=> 0
            ),
          ]
      ),
      ScreeningPage(
          page: 11,
          contents: [
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.IMAGE,
              options: [Data(value: "surgery_in_the_uterus_ovary_vagina.png")],
            ),
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.PAGE_INDICATOR,
              initialValue: 5,
            ),
            Content(
              key: 'rd2',
              label: "Do you have a history of  surgery  in the Uterus / Ovary / Vagina due to following causes? (Tumor related, Menstrual irregularity related, Birth defect related)",
              type: ContentEnum.RADIO_GROUP,
              initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'rd2')?.answerText?.first: null,
              readOnly: isDetailsView,
              options: YesNoEnum.getDataList(),
            ),
          ]
      ),

      ScreeningPage(
          page: 12,
          contents: [
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.IMAGE,
              options: [Data(value: "lower_abdominal_pain_during_menstruation.png")],
            ),
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.PAGE_INDICATOR,
              initialValue: 6,
            ),
            Content(
                key: 'sm1',
                label: "Do you usually experience lower abdominal pain during menstruation?",
                type: ContentEnum.LOWER_ABDOMIAL_PAIN,
                initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'sm1')?.answerText?.first: null,
                readOnly: isDetailsView,
                options: YesNoEnum.getDataList(),
                children:[
                  Content(
                    isVisible: !isDetailsView,
                    type: ContentEnum.IMAGE,
                    options: [Data(value: Utils.isLocaleEn()? "rating_severe_pain.png": "rating_severe_pain_bn.png")],
                  ),
                  Content(
                    key: 'sm2',
                    label: "How severe is the pain you usually experience?",
                    type: ContentEnum.RADIO_GROUP,
                    initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'sm2')?.answerText?.first: null,
                    readOnly: isDetailsView,
                    options: PainRatingEnum.getDataList(),
                    valueTransformer: (value)=> value==1?0:
                                                value==2?0:
                                                value==3?0:
                                                value==4?1:value
                  ),
                  Content(
                    key: 'sm3',
                    label: "Which pattern of pain do you usually experience during your menstruation from the following options? (You may select the option that most closely matches your usual pattern of pain)",
                    type: ContentEnum.RADIO_GROUP,
                    initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'sm3')?.answerText?.first: null,
                    readOnly: isDetailsView,
                    options: PatternOfPainEnum.getDataList(),
                    valueTransformer: (value)=> value==1?1:
                                                value==2?1:
                                                value==3?0:
                                                value==4?0:value,
                  ),
                  Content(
                    key: 'sm4',
                    label: "Does the pain gradually increase during each menstrual cycle compared to previous?",
                    type: ContentEnum.RADIO_GROUP,
                    initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'sm4')?.answerText?.first: null,
                    readOnly: isDetailsView,
                    options: YesNoOftenEnum.getDataList(),
                    valueTransformer: (value)=> value==2?1:value,
                  ),
                ]
            ),

          ]
      ),
      ScreeningPage(
          page: 13,
          contents: [
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.IMAGE,
              options: [Data(value: "taking_painkiller_during_menstruation.png")],
            ),
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.PAGE_INDICATOR,
              initialValue: 7,
            ),
            Content(
                key: 'sm7',
                label: "Do you usually take any painkillers for pain during menstruation?",
                type: ContentEnum.TAKE_ANY_PAINKILLER,
                options: YesNoEnum.getDataList(),
                initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'sm7')?.answerText?.first: null,
                readOnly: isDetailsView,
                children: [
                  Content(
                    key: 'sm8',
                    label: "Does the menstrual pain usually subside with medication?",
                    type: ContentEnum.RADIO_GROUP,
                    options: YesNoEnum.getDataList(),
                    initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'sm8')?.answerText?.first: null,
                    readOnly: isDetailsView,
                    valueTransformer: (value)=> value==0?1:0,
                  ),
                ]
            ),
          ]
      ),
      ScreeningPage(
          page: 14,
          contents: [
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.IMAGE,
              options: [Data(value: "lower_abdominal_pain_for_six_month.png")],
            ),
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.PAGE_INDICATOR,
              initialValue: 8,
            ),
            Content(
              key: 'sm5',
              label: "For the last 6 months or more, have you experience lower abdominal pain aside from your menstrual period, and/or does this pain sometimes persist throughout the month?",
              type: ContentEnum.RADIO_GROUP,
              initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'sm5')?.answerText?.first: null,
              readOnly: isDetailsView,
              options: YesNoEnum.getDataList(),
            ),
          ]
      ),
      ScreeningPage(
          page: 15,
          contents: [
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.IMAGE,
              options: [Data(value: "pain_during_intercourse.png")],
            ),
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.PAGE_INDICATOR,
              initialValue: 9,
            ),
            Content(
              key: 'sm6',
              label: 'Do you experience pain during intercourse?',
              description: 'Pain that occurs during sexual intercourse and is felt in the deeper parts of the vagina or lower abdomen. The pain begins after some time of pain-free sexual activity.',
              type: ContentEnum.RADIO_GROUP,
              initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'sm6')?.answerText?.first: null,
              readOnly: isDetailsView,
              options: YesNoEnum.getDataList(),
            ),
          ]
      ),
      ScreeningPage(
          page: 16,
          contents: [
            Content(
              isVisible: !isDetailsView,
              readOnly: isDetailsView,
              type: ContentEnum.LABEL,
              figures: [
                Data(value: "constipation.png", labelEn: 'Constipation'),
                Data(value: "diarrhoea.png", labelEn: 'Diarrhoea'),
                Data(value: "blood_in_stools.png", labelEn: 'Have blood in stools'),
                Data(value: "abdominal_fullness.png",labelEn: 'Feeling of abdominal fullness'),
                Data(value: "nausea.png", labelEn: 'Nausea'),
                Data(value: "flatulence.png", labelEn: 'Flatulence'),
                Data(value: "abdominal_discomfort.png", labelEn: 'Abdominal discomfort during menstruation'),
              ],
              figuresColumn: 3
            ),
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.PAGE_INDICATOR,
              initialValue: 10,
            ),
            Content(
              key: 'smi1',
              label: 'Do you experience any one or more of the following during menstruation: constipation, diarrhea, have blood in stool, feeling of abdominal fullness, nausea, flatulence, or abdominal discomfort?',
              type: ContentEnum.EXPERIENCE_CONSTIPATION,
              options: YesNoEnum.getDataList(),
              initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'smi1')?.answerText: null,
              readOnly: isDetailsView,
              children: [
                Content(
                    key: 'smi1_child',
                    type: ContentEnum.CHECKBOX_GROUP,
                    initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'smi1')?.answerText: null,
                    readOnly: isDetailsView,
                    options: [
                      Data(value: 1, labelEn: 'Constipation'),
                      Data(value: 2, labelEn: 'Diarrhoea'),
                      Data(value: 3, labelEn: 'Have blood in stools'),
                      Data(value: 4, labelEn: 'Feeling of abdominal fullness'),
                      Data(value: 5, labelEn: 'Nausea'),
                      Data(value: 6, labelEn: 'Flatulence'),
                      Data(value: 7, labelEn: 'Abdominal discomfort during menstruation')
                    ],
                ),
              ]
            ),
          ]
      ),
      ScreeningPage(
          page: 17,
          contents: [
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.IMAGE,
              options: [Data(value: "pain_during_defecation.png")],
            ),
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.PAGE_INDICATOR,
              initialValue: 11,
            ),
            Content(
              key: 'sd2',
              label: 'Do you have pain during defecation in your anus while you have your period?',
              type: ContentEnum.RADIO_GROUP,
              initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'sd2')?.answerText?.first: null,
              readOnly: isDetailsView,
              options: YesNoEnum.getDataList(),
            ),
          ]
      ),
      ScreeningPage(
          page: 18,
          contents: [
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.IMAGE,
              options: [Data(value: "pain_while_urinate_during_menstruation.png")],
            ),
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.PAGE_INDICATOR,
              initialValue: 12,
            ),
            Content(
              key: 'sd1',
              label: 'Do you feel pain when you urinate during menstruation?',
              type: ContentEnum.RADIO_GROUP,
              initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'sd1')?.answerText?.first: null,
              readOnly: isDetailsView,
              options: YesNoEnum.getDataList(),
            ),
          ]
      ),
      ScreeningPage(
          page: 19,
          contents: [
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.IMAGE,
              options: [Data(value: "absent_from_work_during_periods.png")],
            ),
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.PAGE_INDICATOR,
              initialValue: 13,
            ),
            Content(
              key: 'smi3',
              label: 'Are you absent from class/work more often during your periods because of pain?',
              type: ContentEnum.RADIO_GROUP,
              initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'smi3')?.answerText?.first: null,
              readOnly: isDetailsView,
              options: YesNoEnum.getDataList(),
            ),
          ]
      ),
      ScreeningPage(
          page: 20,
          contents: [
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.IMAGE,
              options: [Data(value: "depressed_or_anxious_due_to_infertility.png")],
            ),
            Content(
              isVisible: !isDetailsView,
              type: ContentEnum.PAGE_INDICATOR,
              initialValue: 14,
            ),
            Content(
              key: 'smi2',
              type: ContentEnum.FEELING_DEPRESSED_ANXIOUS,
              initialValue: isDetailsView? inputs?.firstWhereOrNull((item)=>item?.questionCode == 'smi2')?.answerText?.first: null,
              readOnly: isDetailsView,
              options: YesNoEnum.getDataList(),
            ),
          ]
      ),
    ];
  }

  //transformer used globally
  AgeValueTrandformer(value){
    int age = DateTime.now().year - (value as DateTime).year;
    if(age < 30) return 0;
    else if(age >= 30 && age <= 49) return 1;
    else return 0;
  }

}