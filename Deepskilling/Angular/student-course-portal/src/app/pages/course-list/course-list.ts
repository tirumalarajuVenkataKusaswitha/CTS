import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';
import { CourseCard } from '../../components/course-card/course-card';

@Component({
  selector: 'app-course-list',
  standalone: true,
  imports: [CommonModule, CourseCard],
  templateUrl: './course-list.html',
  styleUrl: './course-list.css'
})
export class CourseList {

  courses = [
    {
      id: 1,
      name: 'Angular',
      code: 'ANG101'
    },
    {
      id: 2,
      name: 'Java',
      code: 'JAVA201'
    },
    {
      id: 3,
      name: 'Python',
      code: 'PY301'
    }
  ];

}