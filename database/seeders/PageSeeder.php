<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Page;
use App\Models\PageSection;
use App\Models\PageSectionField;
use App\Models\PageSectionItem;
use Illuminate\Support\Str;

class PageSeeder extends Seeder
{
    public function run(): void
    {
        // Create pages
        $pages = [
            [
                'name' => 'Home',
                'slug' => 'home',
                'is_cms' => true,
                'sections' => [
                    [
                        'section_name' => 'Hero Banner',
                        'section_type' => 'content',
                        'order' => 1,
                        'fields' => [
                            ['field_name' => 'title', 'field_type' => 'text'],
                            ['field_name' => 'subtitle', 'field_type' => 'text'],
                            ['field_name' => 'background_image', 'field_type' => 'image'],
                            ['field_name' => 'button_text', 'field_type' => 'text'],
                            ['field_name' => 'button_link', 'field_type' => 'text'],
                        ]
                    ],
                    [
                        'section_name' => 'Featured Categories',
                        'section_type' => 'content',
                        'order' => 2,
                        'is_listable' => true,
                        'fields' => [
                            ['field_name' => 'category_name', 'field_type' => 'text'],
                            ['field_name' => 'category_image', 'field_type' => 'image'],
                            ['field_name' => 'category_link', 'field_type' => 'text'],
                        ]
                    ],
                    [
                        'section_name' => 'Featured Products',
                        'section_type' => 'content',
                        'order' => 3,
                        'fields' => [
                            ['field_name' => 'title', 'field_type' => 'text'],
                            ['field_name' => 'product_ids', 'field_type' => 'text', 'is_multiple' => true],
                        ]
                    ],
                    [
                        'section_name' => 'Newsletter',
                        'section_type' => 'form',
                        'order' => 4,
                        'fields' => [
                            ['field_name' => 'title', 'field_type' => 'text'],
                            ['field_name' => 'description', 'field_type' => 'textarea'],
                            ['field_name' => 'button_text', 'field_type' => 'text'],
                        ]
                    ],
                ]
            ],
            [
                'name' => 'About Us',
                'slug' => 'about',
                'is_cms' => true,
                'sections' => [
                    [
                        'section_name' => 'Company Story',
                        'section_type' => 'content',
                        'order' => 1,
                        'fields' => [
                            ['field_name' => 'title', 'field_type' => 'text'],
                            ['field_name' => 'content', 'field_type' => 'textarea'],
                            ['field_name' => 'image', 'field_type' => 'image'],
                        ]
                    ],
                    [
                        'section_name' => 'Team Members',
                        'section_type' => 'content',
                        'order' => 2,
                        'is_listable' => true,
                        'fields' => [
                            ['field_name' => 'name', 'field_type' => 'text'],
                            ['field_name' => 'position', 'field_type' => 'text'],
                            ['field_name' => 'bio', 'field_type' => 'textarea'],
                            ['field_name' => 'photo', 'field_type' => 'image'],
                        ]
                    ],
                ]
            ],
            [
                'name' => 'Contact',
                'slug' => 'contact',
                'is_cms' => true,
                'sections' => [
                    [
                        'section_name' => 'Contact Information',
                        'section_type' => 'content',
                        'order' => 1,
                        'fields' => [
                            ['field_name' => 'address', 'field_type' => 'text'],
                            ['field_name' => 'phone', 'field_type' => 'text'],
                            ['field_name' => 'email', 'field_type' => 'text'],
                            ['field_name' => 'business_hours', 'field_type' => 'textarea'],
                        ]
                    ],
                    [
                        'section_name' => 'Contact Form',
                        'section_type' => 'form',
                        'order' => 2,
                        'fields' => [
                            ['field_name' => 'title', 'field_type' => 'text'],
                            ['field_name' => 'description', 'field_type' => 'textarea'],
                        ]
                    ],
                    [
                        'section_name' => 'Map',
                        'section_type' => 'content',
                        'order' => 3,
                        'fields' => [
                            ['field_name' => 'embed_code', 'field_type' => 'textarea'],
                        ]
                    ],
                ]
            ],
            [
                'name' => 'FAQ',
                'slug' => 'faq',
                'is_cms' => true,
                'sections' => [
                    [
                        'section_name' => 'Frequently Asked Questions',
                        'section_type' => 'content',
                        'order' => 1,
                        'is_listable' => true,
                        'fields' => [
                            ['field_name' => 'question', 'field_type' => 'text'],
                            ['field_name' => 'answer', 'field_type' => 'textarea'],
                        ]
                    ],
                ]
            ],
            [
                'name' => 'Terms & Conditions',
                'slug' => 'terms',
                'is_cms' => true,
                'sections' => [
                    [
                        'section_name' => 'Terms and Conditions',
                        'section_type' => 'content',
                        'order' => 1,
                        'fields' => [
                            ['field_name' => 'content', 'field_type' => 'textarea'],
                        ]
                    ],
                ]
            ],
            [
                'name' => 'Privacy Policy',
                'slug' => 'privacy',
                'is_cms' => true,
                'sections' => [
                    [
                        'section_name' => 'Privacy Policy',
                        'section_type' => 'content',
                        'order' => 1,
                        'fields' => [
                            ['field_name' => 'content', 'field_type' => 'textarea'],
                        ]
                    ],
                ]
            ],
        ];

        foreach ($pages as $pageData) {
            $page = Page::create([
                'name' => $pageData['name'],
                'slug' => $pageData['slug'],
                'is_cms' => $pageData['is_cms'],
            ]);

            foreach ($pageData['sections'] as $sectionData) {
                $section = PageSection::create([
                    'page_id' => $page->id,
                    'section_name' => $sectionData['section_name'],
                    'slug' => Str::slug($sectionData['section_name']),
                    'section_type' => $sectionData['section_type'],
                    'order' => $sectionData['order'],
                    'is_listable' => $sectionData['is_listable'] ?? false,
                ]);

                foreach ($sectionData['fields'] as $fieldData) {
                    PageSectionField::create([
                        'page_section_id' => $section->id,
                        'field_name' => $fieldData['field_name'],
                        'field_type' => $fieldData['field_type'],
                        'is_multiple' => $fieldData['is_multiple'] ?? false,
                    ]);
                }
            }

            $this->command->info("Page created: {$page->name}");
        }
    }
}